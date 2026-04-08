-- Database Setup Script for Training Website
-- Run this script in MySQL to create the database and table

-- Create Database
CREATE DATABASE IF NOT EXISTS lms_db;

-- Use the database
USE lms_db;

-- Create Registrations Table
CREATE TABLE IF NOT EXISTS registrations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  course VARCHAR(100) NOT NULL,
  message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create Index for better query performance
CREATE INDEX idx_email ON registrations(email);
CREATE INDEX idx_course ON registrations(course);
CREATE INDEX idx_created_at ON registrations(created_at);

-- Display table structure
DESCRIBE registrations;

-- Success message
SELECT 'Database and table created successfully!' AS Status;
