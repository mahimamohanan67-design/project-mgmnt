CREATE DATABASE IF NOT EXISTS presentation_system;
USE presentation_system;

-- Users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    college_id VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    user_type ENUM('student', 'teacher', 'admin') DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Presentations table
CREATE TABLE presentations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    time TIME NOT NULL,
    duration INT DEFAULT 30,
    group_name VARCHAR(50) NOT NULL,
    project_title TEXT NOT NULL,
    members JSON, -- Store as JSON array
    guide VARCHAR(100) NOT NULL,
    venue VARCHAR(100) NOT NULL,
    status ENUM('scheduled', 'presented', 'pending', 'cancelled') DEFAULT 'scheduled',
    rating INT DEFAULT 0,
    created_by VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(college_id) ON DELETE SET NULL
);

-- Weekly reports table
CREATE TABLE weekly_reports (
    id INT PRIMARY KEY AUTO_INCREMENT,
    group_number VARCHAR(50),
    members TEXT,
    guide_name VARCHAR(100),
    project_title TEXT,
    date_range VARCHAR(100),
    work_done TEXT,
    report_making TEXT,
    paper_published TEXT,
    guide_comments TEXT,
    created_by VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(college_id) ON DELETE SET NULL
);

-- Project diary table
CREATE TABLE project_diary (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    activity TEXT NOT NULL,
    hours DECIMAL(4,2),
    remarks TEXT,
    status ENUM('pending', 'inprogress', 'complete') DEFAULT 'pending',
    created_by VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(college_id) ON DELETE SET NULL
);

-- Attendance table
CREATE TABLE attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    group_name VARCHAR(50) NOT NULL,
    members_present JSON, -- Store present member IDs as JSON
    total_members INT,
    created_by VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_presentations_date ON presentations(date);
CREATE INDEX idx_presentations_status ON presentations(status);
CREATE INDEX idx_users_college_id ON users(college_id);