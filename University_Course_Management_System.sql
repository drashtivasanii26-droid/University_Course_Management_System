
-- =====================================
-- UNIVERSITY COURSE MANAGEMENT SYSTEM
-- =====================================

-- =========================
-- Create Database
-- =========================

CREATE DATABASE IF NOT EXISTS University_Course_Management;
USE University_Course_Management;

-- =============================
-- 1. DEPARTMENTS TABLE
-- ==============================

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

-- =======================
-- DEPARTMENTS DATA
-- =======================

INSERT INTO Departments VALUES
(1, 'PYTHON'),
(2, 'Mathematics'),
(3, 'POWER BI'),
(4, 'AI_ML'),
(5, 'DATA SCIENCE');

SELECT * FROM Departments;

-- =====================
-- 2. STUDENTS TABLE
-- =====================

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

-- =================
-- STUDENTS DATA
-- =================

INSERT INTO Students VALUES
(1, 'Jahi', 'Doe', 'john.doe@email.com',
 '2000-01-15', '2022-08-01'),

(2, 'Jani', 'Smith', 'jane.smith@email.com',
 '1999-05-25', '2021-08-01'),

(3, 'Alivish', 'Johnson', 'alice.johnson@email.com',
 '2001-12-10', '2022-08-01'),

(4, 'Bijara', 'Brown', 'bob.brown@email.com',
 '2000-08-20', '2022-08-01'),

(5, 'Charlie', 'Davis', 'charlie.davis@email.com',
 '2001-03-12', '2022-08-01'),

(6, 'Drashti', 'Vasani', 'drashti@email.com',
 '2002-05-15', '2023-08-01');

SELECT * FROM Students;

-- =====================
-- 3. COURSES TABLE
-- =====================

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

-- =====================
-- COURSES DATA
-- =====================

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Algorithms', 2, 3),
(104, 'Machine Learning', 4, 4),
(105, 'Data Analysis', 5, 4),
(106, 'Python Programming', 1, 3);

SELECT * FROM Courses;

-- ========================
-- 4. INSTRUCTORS TABLE
-- ========================

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

-- ====================
-- INSTRUCTORS DATA
-- ====================

INSERT INTO Instructors
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com',1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com',2),
(3, 'Charlie', 'Wilson', 'charlie.wilson@univ.com',3),
(4, 'Diana', 'Miller', 'diana.miller@univ.com',4),
(5, 'Eve', 'Davis', 'eve.davis@univ.com',5),
(6, 'David', 'Smith', 'david.smith@univ.com',1);

SELECT * FROM Instructors;

-- ======================
-- 5. ENROLLMENTS TABLE
-- ======================

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

-- =====================
-- ENROLLMENTS DATA
-- =====================

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 1, 102, '2022-08-01'),
(3, 2, 101, '2021-08-01'),
(4, 2, 102, '2021-08-01'),
(5, 3, 101, '2022-08-01'),
(6, 3, 102, '2022-08-01'),
(7, 4, 101, '2022-08-01'),
(8, 4, 102, '2022-08-01'),
(9, 5, 101, '2022-08-01'),
(10, 5, 102, '2022-08-01'),
(11, 6, 101, '2023-08-01'),
(12, 6, 102, '2023-08-01');

SELECT * FROM Enrollments;

-- Perform CRUD Operations on all tables

-- CREATE

-- DEPARTMENTS
INSERT INTO Departments
VALUES (6, 'DATA ANALYTICS');

-- STUDENTS
INSERT INTO Students
VALUES (7, 'Rahul', 'Shah', 'rahul@gmail.com',
'2003-05-15', '2024-08-01');

-- COURSES
INSERT INTO Courses
VALUES (107, 'SQL Advanced', 1, 4);

-- INSTRUCTORS
INSERT INTO Instructors
VALUES (7, 'Rahul', 'Patel', 'rahul@univ.com', 1);

-- ENROLLMENTS
INSERT INTO Enrollments
VALUES (13, 7, 107, '2024-08-01');

-- READ

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Enrollments;

-- UPDATE

-- DEPARTMENTS
UPDATE Departments
SET DepartmentName = 'DATA SCIENCE'
WHERE DepartmentID = 6;

SELECT * FROM Departments;

-- STUDENTS
UPDATE Students
SET FirstName = 'Rahul Kumar'
WHERE StudentID = 7;

SELECT * FROM Students;

-- COURSES
UPDATE Courses
SET CourseName = 'Advanced SQL'
WHERE CourseID = 107;

SELECT * FROM Courses;

-- INSTRUCTORS
UPDATE Instructors
SET FirstName = 'Rahil Kachi'
WHERE InstructorID = 7;

SELECT * FROM Instructors;

-- ENROLLMENTS
UPDATE Enrollments
SET CourseID = 104
WHERE EnrollmentID = 13;

SELECT * FROM Enrollments;

-- DELETE

-- ENROLLMENTS (Delete Child Table First)
DELETE FROM Enrollments
WHERE EnrollmentID = 13;

Select * FROM Enrollments;

-- COURSES
DELETE FROM Courses
WHERE CourseID = 107;

Select * FROM Courses;

-- INSTRUCTORS
DELETE FROM Instructors
WHERE InstructorID = 7;

Select * FROM Instructors;

-- STUDENTS
DELETE FROM Students
WHERE StudentID = 7;

Select * FROM Students;

-- DEPARTMENTS (Delete Last)
DELETE FROM Departments
WHERE DepartmentID = 6;

Select * FROM Departments;

-- Retrieve students who enrolled after 2022

SELECT * FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- Retrieve courses offered by the Mathematics department with a limit of 5 courses

SELECT c.CourseID, c.CourseName
FROM Courses c
JOIN Departments d
ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT c.CourseName,
       COUNT(e.StudentID) AS Total_Students
FROM Courses c
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- Find students who are enrolled in both Introduction to SQL and Data Structures

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Calculate the average number of credits for all courses

SELECT AVG(Credits) AS Average_Credits
FROM Courses;

-- Find the maximum salary of instructors in the Computer Science department

ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);

UPDATE Instructors SET Salary = 50000 WHERE InstructorID = 1;
UPDATE Instructors SET Salary = 60000 WHERE InstructorID = 2;
UPDATE Instructors SET Salary = 45000 WHERE InstructorID = 3;
UPDATE Instructors SET Salary = 70000 WHERE InstructorID = 4;
UPDATE Instructors SET Salary = 55000 WHERE InstructorID = 5;
UPDATE Instructors SET Salary = 65000 WHERE InstructorID = 6;

INSERT INTO Departments
VALUES (7, 'Computer Science');

UPDATE Instructors
SET DepartmentID = 7
WHERE InstructorID = 6;

SELECT * FROM Instructors;

SELECT MAX(i.Salary) AS Maximum_Salary
FROM Instructors i
JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- Count the number of students enrolled in each department

SELECT d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS Total_Students
FROM Departments d
JOIN Courses c
ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- INNER JOIN: Retrieve students and their corresponding courses

SELECT s.FirstName,
       s.LastName,
       c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- LEFT JOIN: Retrieve students and their corresponding courses

SELECT s.FirstName,
       s.LastName,
       c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

-- Subquery: Find students enrolled in courses that have more than 10 students

SELECT *
FROM Students
WHERE StudentID IN
(
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN
    (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

-- Extract the year from the EnrollmentDate of students

SELECT StudentID,
         FirstName,
         LastName,
         YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Concatenate the instructor's first and last name

SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- Calculate the running total of students enrolled in courses

SELECT EnrollmentID,
       StudentID,
       CourseID,
       EnrollmentDate,
       COUNT(*) OVER (
           ORDER BY EnrollmentDate, EnrollmentID
       ) AS Running_Total
FROM Enrollments;

-- Label students as Senior or Junior based on their year of enrollment

SELECT StudentID,
       EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS Student_Status
FROM Enrollments;
