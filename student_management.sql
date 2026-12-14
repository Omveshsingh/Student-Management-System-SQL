-- Student Management Database (MySQL 8.0+)
-- Run this script in MySQL Workbench or the MySQL command-line client.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    city VARCHAR(60),
    admission_date DATE NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits TINYINT NOT NULL CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5,2),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES courses(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id),
    CONSTRAINT chk_marks CHECK (marks IS NULL OR marks BETWEEN 0 AND 100)
);

-- Sample data
INSERT INTO students (student_id, full_name, email, city, admission_date) VALUES
(101, 'Aarav Sharma', 'aarav@example.com', 'Ludhiana', '2025-08-01'),
(102, 'Riya Verma', 'riya@example.com', 'Jalandhar', '2025-08-02'),
(103, 'Kabir Singh', 'kabir@example.com', 'Amritsar', '2025-08-03'),
(104, 'Meera Patel', 'meera@example.com', 'Ludhiana', '2025-08-04');

INSERT INTO courses (course_id, course_name, credits) VALUES
(1, 'Database Management Systems', 4),
(2, 'Java Programming', 3),
(3, 'Data Structures', 4);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(101, 1, '2025-08-10', 88.50),
(101, 2, '2025-08-10', 91.00),
(102, 1, '2025-08-11', 79.00),
(102, 3, '2025-08-11', 84.00),
(103, 2, '2025-08-12', 73.50),
(104, 1, '2025-08-12', 95.00);

-- 1. Display all students
SELECT * FROM students;

-- 2. Find students from a particular city
SELECT student_id, full_name, email
FROM students
WHERE city = 'Ludhiana';

-- 3. Sort students alphabetically
SELECT student_id, full_name
FROM students
ORDER BY full_name ASC;

-- 4. Count students in each city
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
ORDER BY student_count DESC;

-- 5. Join students, enrollments and courses
SELECT s.student_id, s.full_name, c.course_name, e.marks
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.student_id
INNER JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id, c.course_name;

-- 6. Average marks in each course
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
INNER JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;

-- 7. Students scoring above the overall average (subquery)
SELECT DISTINCT s.student_id, s.full_name
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 8. List every student, including students with no enrollment (LEFT JOIN)
SELECT s.student_id, s.full_name, c.course_name
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id = s.student_id
LEFT JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id;

-- 9. Update a student's city (example)
UPDATE students
SET city = 'Chandigarh'
WHERE student_id = 104;

-- 10. Delete an enrollment (example; does not delete the student)
DELETE FROM enrollments
WHERE student_id = 103 AND course_id = 2;

-- 11. Verify the update and deletion
SELECT * FROM students WHERE student_id = 104;
SELECT * FROM enrollments WHERE student_id = 103;
