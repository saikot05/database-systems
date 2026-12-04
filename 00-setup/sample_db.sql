-- ============================================================
-- University Sample Database (MySQL / MariaDB)
-- এই repo এর সব example এই database এর উপর
-- Run: mysql -u root -p < sample_db.sql
-- ============================================================

DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;

-- 1. departments
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50) NOT NULL UNIQUE,
    building   VARCHAR(30)
);

-- 2. instructors
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    name          VARCHAR(50) NOT NULL,
    dept_id       INT NOT NULL,
    salary        DECIMAL(10,2) CHECK (salary > 0),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 3. students
CREATE TABLE students (
    student_id     INT PRIMARY KEY AUTO_INCREMENT,
    name           VARCHAR(50) NOT NULL,
    email          VARCHAR(80) UNIQUE,
    dept_id        INT NOT NULL,
    birth_date     DATE,
    cgpa           DECIMAL(3,2) CHECK (cgpa BETWEEN 0 AND 4),
    admission_year INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 4. courses
CREATE TABLE courses (
    course_id     VARCHAR(10) PRIMARY KEY,
    title         VARCHAR(80) NOT NULL,
    credit        DECIMAL(2,1) NOT NULL,
    dept_id       INT NOT NULL,
    instructor_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 5. enrollments (students <-> courses, Many to Many)
CREATE TABLE enrollments (
    student_id INT,
    course_id  VARCHAR(10),
    semester   VARCHAR(15),
    grade      VARCHAR(2),
    PRIMARY KEY (student_id, course_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- ============================================================
-- Sample Data
-- ============================================================

INSERT INTO departments VALUES
(1, 'Computer Science and Engineering', 'Building A'),
(2, 'Electrical and Electronic Engineering', 'Building B'),
(3, 'Mathematics', 'Building C'),
(4, 'Physics', 'Building C');

INSERT INTO instructors VALUES
(101, 'Dr. Rahman',  1, 95000.00),
(102, 'Dr. Akter',   1, 88000.00),
(103, 'Mr. Hossain', 1, 72000.00),
(104, 'Dr. Karim',   2, 91000.00),
(105, 'Ms. Sultana', 3, 70000.00),
(106, 'Dr. Islam',   4, 85000.00);

INSERT INTO students (name, email, dept_id, birth_date, cgpa, admission_year) VALUES
('Saikot Ahmed',   'saikot@example.com',  1, '2003-04-12', 3.78, 2022),
('Rafiq Hasan',    'rafiq@example.com',   1, '2002-11-03', 3.45, 2022),
('Nusrat Jahan',   'nusrat@example.com',  1, '2003-01-25', 3.92, 2022),
('Tanvir Alam',    'tanvir@example.com',  1, '2003-07-18', 2.85, 2022),
('Mim Chowdhury',  'mim@example.com',     2, '2002-09-09', 3.60, 2022),
('Sohan Mia',      'sohan@example.com',   2, '2003-02-14', 3.10, 2023),
('Farhana Akter',  'farhana@example.com', 3, '2003-05-30', 3.88, 2023),
('Imran Khan',     'imran@example.com',   3, '2002-12-22', 2.50, 2023),
('Lamia Rahman',   'lamia@example.com',   4, '2003-03-07', 3.35, 2023),
('Jubayer Ali',    'jubayer@example.com', 4, '2003-08-19', 3.05, 2023),
('Tasnim Sarker',  'tasnim@example.com',  1, '2004-01-10', 3.70, 2023),
('Arif Billah',    'arif@example.com',    2, '2003-10-05', NULL, 2024);

INSERT INTO courses VALUES
('CSE3101', 'Database Systems',             3.0, 1, 101),
('CSE2101', 'Data Structures',              3.0, 1, 102),
('CSE3201', 'Algorithms',                   3.0, 1, 102),
('CSE2201', 'Object Oriented Programming',  3.0, 1, 103),
('EEE2101', 'Circuit Theory',               3.0, 2, 104),
('MAT1101', 'Calculus',                     3.0, 3, 105),
('PHY1101', 'Physics I',                    3.0, 4, 106),
('CSE4101', 'Machine Learning',             3.0, 1, NULL);

INSERT INTO enrollments VALUES
(1, 'CSE3101', 'Fall-2025',   'A'),
(1, 'CSE2101', 'Spring-2025', 'A+'),
(1, 'CSE3201', 'Fall-2025',   'A-'),
(2, 'CSE3101', 'Fall-2025',   'B+'),
(2, 'CSE2101', 'Spring-2025', 'B'),
(3, 'CSE3101', 'Fall-2025',   'A+'),
(3, 'CSE2101', 'Spring-2025', 'A+'),
(3, 'CSE3201', 'Fall-2025',   'A'),
(4, 'CSE3101', 'Fall-2025',   'C+'),
(4, 'CSE2201', 'Spring-2025', 'C'),
(5, 'EEE2101', 'Fall-2025',   'A-'),
(5, 'MAT1101', 'Spring-2025', 'B+'),
(6, 'EEE2101', 'Fall-2025',   'B'),
(6, 'MAT1101', 'Spring-2025', 'B-'),
(7, 'MAT1101', 'Spring-2025', 'A+'),
(7, 'PHY1101', 'Fall-2025',   'A'),
(8, 'MAT1101', 'Spring-2025', 'C'),
(9, 'PHY1101', 'Fall-2025',   'B+'),
(10,'PHY1101', 'Fall-2025',   'B'),
(11,'CSE2101', 'Spring-2025', 'A-'),
(11,'CSE2201', 'Spring-2025', 'A'),
(11,'CSE3101', 'Fall-2025',   'A-');

SELECT 'Setup complete!' AS message;
SELECT COUNT(*) AS total_students FROM students;