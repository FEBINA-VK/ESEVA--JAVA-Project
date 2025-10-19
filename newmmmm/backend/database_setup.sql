-- Akshaya Portal Database Setup Script
-- Run this script in your MySQL Workbench to create the required tables

USE akshaya_portal;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    aadhaar VARCHAR(12),
    password_hash VARCHAR(255) NOT NULL,
    address TEXT,
    district VARCHAR(50),
    pincode VARCHAR(10),
    profile_picture VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create services table
CREATE TABLE IF NOT EXISTS services (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    documents_required JSON,
    duration_minutes INT DEFAULT 30,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create centres table
CREATE TABLE IF NOT EXISTS centres (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    address TEXT NOT NULL,
    district VARCHAR(50) NOT NULL,
    pincode VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create bookings table
CREATE TABLE IF NOT EXISTS bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id VARCHAR(50) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    centre_id INT NOT NULL,
    booking_date DATE NOT NULL,
    time_slot VARCHAR(20) NOT NULL,
    status ENUM('pending', 'confirmed', 'completed', 'cancelled') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    FOREIGN KEY (centre_id) REFERENCES centres(id) ON DELETE CASCADE
);

-- Create applications table
CREATE TABLE IF NOT EXISTS applications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    application_id VARCHAR(50) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    booking_id INT,
    status ENUM('submitted', 'under_review', 'approved', 'rejected', 'completed') DEFAULT 'submitted',
    submitted_documents JSON,
    review_notes TEXT,
    approved_by INT,
    approved_at TIMESTAMP NULL,
    completed_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE SET NULL
);

-- Create application_status_logs table
CREATE TABLE IF NOT EXISTS application_status_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    status VARCHAR(50) NOT NULL,
    notes TEXT,
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (application_id) REFERENCES applications(id) ON DELETE CASCADE
);

-- Insert default services
INSERT IGNORE INTO services (name, description, documents_required, duration_minutes, is_active) VALUES
('Birth Certificate', 'Apply for new birth certificate', '["Aadhaar Card", "Hospital Birth Record", "Parent\'s ID Proof"]', 30, true),
('Income Certificate', 'Apply for income certificate', '["Aadhaar Card", "Ration Card", "Bank Statement", "Salary Certificate"]', 45, true),
('Caste Certificate', 'Apply for caste certificate', '["Aadhaar Card", "Existing Caste Certificate", "Ration Card"]', 40, true),
('Domicile Certificate', 'Apply for domicile certificate', '["Aadhaar Card", "Voter ID", "Electricity Bill", "Property Documents"]', 35, true);

-- Insert default centres
INSERT IGNORE INTO centres (name, address, district, pincode, phone, email, is_active) VALUES
('Akshaya Centre - Trivandrum', 'Technopark, Trivandrum, Kerala', 'Thiruvananthapuram', '695001', '0471-2555555', 'trivandrum@akshaya.kerala.gov.in', true),
('Akshaya Centre - Kochi', 'Kakkanad, Kochi, Kerala', 'Ernakulam', '682030', '0484-2555555', 'kochi@akshaya.kerala.gov.in', true),
('Akshaya Centre - Kozhikode', 'Calicut, Kozhikode, Kerala', 'Kozhikode', '673001', '0495-2555555', 'kozhikode@akshaya.kerala.gov.in', true);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_user_id ON users(user_id);
CREATE INDEX idx_bookings_date_slot ON bookings(booking_date, time_slot);
CREATE INDEX idx_applications_user_id ON applications(user_id);
CREATE INDEX idx_applications_status ON applications(status);

-- Verify tables were created
SHOW TABLES;
