-- ============================================================
--  Patient Management App - Database Schema
--  Run this file in MySQL before starting the app
-- ============================================================

CREATE DATABASE IF NOT EXISTS patient_db;
USE patient_db;

-- Login Table
CREATE TABLE IF NOT EXISTS users (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL
);

-- Seed admin user  (username: admin, password: admin123)
INSERT IGNORE INTO users (username, password) VALUES ('admin', 'admin123');

-- Patient Table
CREATE TABLE IF NOT EXISTS patients (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    age          INT          NOT NULL,
    gender       VARCHAR(10)  NOT NULL,
    disease      VARCHAR(150) NOT NULL,
    doctor       VARCHAR(100) NOT NULL,
    admit_date   DATE         NOT NULL,
    contact      VARCHAR(15)  NOT NULL
);

-- Sample data
INSERT IGNORE INTO patients (name, age, gender, disease, doctor, admit_date, contact) VALUES
('Ravi Sharma',   35, 'Male',   'Diabetes',     'Dr. Mehta',   '2026-01-10', '9876543210'),
('Priya Singh',   28, 'Female', 'Hypertension', 'Dr. Kapoor',  '2026-02-15', '9123456780'),
('Arjun Patel',   50, 'Male',   'Asthma',       'Dr. Reddy',   '2026-03-05', '9988776655');
