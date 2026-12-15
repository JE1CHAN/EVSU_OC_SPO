CREATE DATABASE IF NOT EXISTS evsu_spo_acr CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE evsu_spo_acr;

-- 1. Users Table (SPO Adviser, Top Editorial Board, Regular Editorial Board, Staff)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    position_title VARCHAR(100) NOT NULL,
    role ENUM('admin', 'member') NOT NULL DEFAULT 'member',
    department ENUM('Administration', 'Writers Department', 'Creatives Department', 'Media Department') NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Quarters & Submission Windows Table
CREATE TABLE quarters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    quarter_name VARCHAR(50) NOT NULL UNIQUE,
    deadline DATETIME NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. ACR Submissions Table
CREATE TABLE submissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    quarter_id INT NOT NULL,
    drive_link TEXT NOT NULL,
    remarks VARCHAR(255) DEFAULT NULL,
    date_submitted DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Submitted', 'Late') NOT NULL DEFAULT 'Submitted',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_user_quarter (user_id, quarter_id),
    CONSTRAINT fk_sub_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_sub_quarter FOREIGN KEY (quarter_id) REFERENCES quarters(id) ON DELETE CASCADE
);

-- Seed Default Accounts (Password for all seed accounts: password123)
INSERT INTO users (full_name, email, password_hash, position_title, role, department) VALUES
('Prof. Juan Dela Cruz', 'adviser@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'SPO Adviser', 'admin', 'Administration'),
('Maria Clara Santos', 'eic@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'Editor-in-Chief (Editorial Board)', 'admin', 'Writers Department'),
('Rafael Mendoza', 'assoc.ed@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'Associate Editor (Editorial Board)', 'admin', 'Creatives Department'),
('Angela Reyes', 'angela.writers@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'Section Editor (Editorial Board)', 'member', 'Writers Department'),
('Carlo Villanueva', 'carlo.creatives@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'Layout Artist (Staff)', 'member', 'Creatives Department'),
('Bianca Torres', 'bianca.media@evsu.edu.ph', '$2y$10$b0JYhqyV8YPlMB/qqlT.CuwBBkgG..r4LTexA8TVto.7nHmLitECq', 'Photojournalist (Staff)', 'member', 'Media Department');

-- Seed Sample Quarter
INSERT INTO quarters (quarter_name, deadline, is_active) VALUES
('Q4 2026', '2026-12-15 23:59:59', 1);
