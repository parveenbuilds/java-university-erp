-- 1️ CREATE DATABASES
CREATE DATABASE IF NOT EXISTS auth_db;
CREATE DATABASE IF NOT EXISTS erp_db;

-- 2️ AUTH DATABASE (auth_db)
USE auth_db;
CREATE TABLE IF NOT EXISTS users_auth (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    role ENUM('ADMIN', 'INSTRUCTOR', 'STUDENT') NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status ENUM('ACTIVE', 'BLOCKED') DEFAULT 'ACTIVE',
    last_login TIMESTAMP NULL
);

-- SAMPLE LOGIN USERS ()
INSERT INTO users_auth (username, role, password_hash)
VALUES
('admin1', 'ADMIN', 'DUMMY_HASH_ADMIN'),
('inst1', 'INSTRUCTOR', 'DUMMY_HASH_INSTRUCTOR'),
('stu1', 'STUDENT', 'DUMMY_HASH_STU1'),
('stu2', 'STUDENT', 'DUMMY_HASH_STU2');

-- 3️ ERP DATABASE (erp_db)
USE erp_db;

-- STUDENTS TABLE
CREATE TABLE IF NOT EXISTS students (
    user_id INT PRIMARY KEY,
    roll_no VARCHAR(20) UNIQUE NOT NULL,
    program VARCHAR(20),
    year INT,
    FOREIGN KEY (user_id) REFERENCES auth_db.users_auth(user_id)
);

-- INSTRUCTORS TABLE
CREATE TABLE IF NOT EXISTS instructors (
    user_id INT PRIMARY KEY,
    department VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES auth_db.users_auth(user_id)
);

-- COURSES TABLE
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    title VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

-- SECTIONS TABLE
CREATE TABLE IF NOT EXISTS sections (
    section_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    instructor_id INT,
    day_time VARCHAR(50),
    room VARCHAR(20),
    capacity INT CHECK (capacity >= 0),
    semester VARCHAR(10),
    year INT,
    drop_deadline DATE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(user_id)
);

-- ENROLLMENTS
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    status ENUM('ENROLLED', 'DROPPED') DEFAULT 'ENROLLED',
    UNIQUE(student_id, section_id),
    FOREIGN KEY (student_id) REFERENCES students(user_id),
    FOREIGN KEY (section_id) REFERENCES sections(section_id)
);

-- Attendance
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('PRESENT', 'ABSENT', 'LATE') NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

-- GRADES TABLE (USED FOR FINAL SCORE STORAGE)
CREATE TABLE IF NOT EXISTS grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    component VARCHAR(50),
    score DECIMAL(5,2),
    weight DECIMAL(5,2) DEFAULT 100.00,
    final_grade VARCHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

-- SETTINGS
CREATE TABLE IF NOT EXISTS settings (
    name VARCHAR(30) PRIMARY KEY,
    value VARCHAR(20)
);

INSERT INTO settings (name, value)
VALUES ('maintenance_mode', 'OFF')
ON DUPLICATE KEY UPDATE value = 'OFF';

-- 4️ SAMPLE DATA
-- Students Linked to Auth Users
INSERT INTO students (user_id, roll_no, program, year)
VALUES
(3, '2023STU001', 'BTech', 1),
(4, '2023STU002', 'BTech', 1);

-- Instructor
INSERT INTO instructors (user_id, department)
VALUES (2, 'CSE');
-- Course
INSERT INTO courses (code, title, credits)
VALUES ('CSE101', 'Intro to Programming', 4);
-- Section
INSERT INTO sections (course_id, instructor_id, day_time, room, capacity, semester, year, drop_deadline)
VALUES (1, 2, 'Mon 10:00', 'B103', 2, 'Spring', 2024, '2025-12-05');

-- Sample ENROLLMENTS (stu1 & stu2 in section 1)
-- student_id=3(stu1), student_id=4(stu2),section_id=1
INSERT INTO enrollments(student_id,section_id)
VALUES
(3,1),
(4,1);
-- 5️ UPDATE PASSWORD HASHES
USE auth_db;
UPDATE users_auth
SET password_hash = '$2a$10$yrOkAv0dEcHB6IkMpjqcZupilV.nfJJITZjEt0kSQwUXmip0LmbXO'
WHERE username = 'admin1';
UPDATE users_auth
SET password_hash = '$2a$10$vrpJPj3OHYLAlD7Qm7nFh.nheslh2ENb6J93Sc/17NncN9gw9yZOm'
WHERE username = 'stu1';
UPDATE users_auth
SET password_hash = '$2a$10$vrpJPj3OHYLAlD7Qm7nFh.nheslh2ENb6J93Sc/17NncN9gw9yZOm'
WHERE username = 'stu2';
UPDATE users_auth
SET password_hash = '$2a$10$k.xa8XbbORO/72mEjEGwCO7lUYzFhor9ZPTwpb81.TjgHspXegYIa'
WHERE username = 'inst1';

