-- STUDENT MANAGEMENT SYSTEM (MySQL)

-- 1. Create Database
DROP DATABASE IF EXISTS StudentManagement;
CREATE DATABASE StudentManagement;

-- 2. Use Database
USE StudentManagement;

-- 3. Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT CHECK (age BETWEEN 1 AND 120),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    email VARCHAR(100) NOT NULL UNIQUE,
    course VARCHAR(50) NOT NULL,
    marks INT CHECK (marks BETWEEN 0 AND 100)
);

-- 4. Insert Student Records
INSERT INTO Students (name, age, gender, email, course, marks)
VALUES
('Rahul', 21, 'Male', 'rahul@gmail.com', 'Java', 85),
('Priya', 20, 'Female', 'priya@gmail.com', 'Python', 90),
('Aman', 22, 'Male', 'aman@gmail.com', 'SQL', 78),
('Sneha', 21, 'Female', 'sneha@gmail.com', 'Java', 95),
('Rohit', 23, 'Male', 'rohit@gmail.com', 'Python', 72);

-- 5. Display All Students
SELECT * FROM Students;

-- 6. Find Students Scoring Above 80
SELECT * FROM Students
WHERE marks > 80;

-- 7. Sort Students by Marks
SELECT * FROM Students
ORDER BY marks DESC;

-- 8. Update Student Marks
UPDATE Students
SET marks = 88
WHERE student_id = 1;

-- 9. Count Total Students
SELECT COUNT(*) AS Total_Students
FROM Students;

-- 10. Find Average Marks
SELECT AVG(marks) AS Average_Marks
FROM Students;

-- 11. Find Highest Marks
SELECT MAX(marks) AS Highest_Marks
FROM Students;

-- 12. Group Students by Course
SELECT course, COUNT(*) AS Total_Students
FROM Students
GROUP BY course;

-- 13. Delete a Student
DELETE FROM Students
WHERE student_id = 5;

-- 14. Create Course Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL UNIQUE,
    duration VARCHAR(30) NOT NULL
);

-- 15. Insert Courses
INSERT INTO Courses (course_name, duration)
VALUES
('Java', '3 Months'),
('Python', '2 Months'),
('SQL', '1 Month');

-- 16. Join Students and Courses
SELECT Students.name, Students.course, Courses.duration
FROM Students
INNER JOIN Courses
ON Students.course = Courses.course_name;
