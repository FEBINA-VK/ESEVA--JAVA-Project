package com.akshaya.controller;

import com.akshaya.dto.AuthResponse;
import com.akshaya.dto.LoginRequest;
import com.akshaya.dto.SignupRequest;
import com.akshaya.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
// FIX 1: Changed @RequestMapping("/auth") to @RequestMapping("/api/auth") 
// to match the frontend's likely call path: http://localhost:8080/api/auth/signup
@RequestMapping("/api/auth") 

// FIX 2: Added the common Live Server port (5500) to the allowed origins 
// to prevent CORS errors when testing the frontend locally.
@CrossOrigin(origins = {"http://localhost:3000", "http://127.0.0.1:3000", "http://localhost:5500", "http://127.0.0.1:5500", "file://"})
public class AuthController {
    
    @Autowired
    private AuthService authService;
    
    @PostMapping("/signup")
    public ResponseEntity<AuthResponse> signup(@Valid @RequestBody SignupRequest signupRequest) {
        try {
            AuthResponse response = authService.signup(signupRequest);
            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            // It's generally better to return a 400 Bad Request instead of throwing a generic RuntimeException
            // This is left as provided, but consider using a custom exception handler.
            throw new RuntimeException("Signup failed: " + e.getMessage());
        }
    }
    
    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(@Valid @RequestBody LoginRequest loginRequest) {
        try {
            AuthResponse response = authService.login(loginRequest);
            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            throw new RuntimeException("Login failed: " + e.getMessage());
        }
    }
    
    @GetMapping("/health")
    public ResponseEntity<String> health() {
        return ResponseEntity.ok("Auth service is running");
    }
}