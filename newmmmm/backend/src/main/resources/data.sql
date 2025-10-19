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




