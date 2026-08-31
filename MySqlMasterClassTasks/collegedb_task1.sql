CREATE DATABASE CollegeManagement;

USE CollegeManagement;

CREATE TABLE Students (
    Student_ID INT UNSIGNED PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    Age INT UNSIGNED NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Year INT UNSIGNED NOT NULL,
    CGPA DECIMAL(3,2) UNSIGNED
);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(1, 'Rahul', 'rahul@gmail.com', '9876543210', 19, 'CSE', 1, 8.50),
(2, 'Priya', 'priya@gmail.com', '9876543211', 20, 'ECE', 2, 7.80),
(3, 'Arjun', 'arjun@gmail.com', '9876543212', 21, 'CSE', 3, 9.10),
(4, 'Sneha', 'sneha@gmail.com', '9876543213', 22, 'IT', 4, 8.20),
(5, 'Karthik', 'karthik@gmail.com', '9876543214', 20, 'CSE', 2, 8.75),
(6, 'Ananya', 'ananya@gmail.com', '9876543215', 23, 'MECH', 4, 7.40),
(7, 'Vikram', 'vikram@gmail.com', '9876543216', 21, 'CSE', 3, 9.30),
(8, 'Pooja', 'pooja@gmail.com', '9876543217', 19, 'ECE', 1, 8.00),
(9, 'Rohit', 'rohit@gmail.com', '9876543218', 22, 'IT', 4, 8.60),
(10, 'Divya', 'divya@gmail.com', '9876543219', 20, 'CSE', 2, 7.95);

SELECT *
FROM Students;

SELECT *
FROM Students
WHERE Department = 'CSE';

SELECT *
FROM Students
WHERE CGPA > 8;

SELECT *
FROM Students
WHERE Age > 20;

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(1, 'Suresh', 'suresh@gmail.com', '9876543220', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(11, 'Suresh', 'rahul@gmail.com', '9876543220', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(11, NULL, 'suresh@gmail.com', '9876543220', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(11, 'Suresh', 'suresh@gmail.com', '9876543220', -21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(12, NULL, 'suresh@gmail.com', '9876543221', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(13, 'Suresh', 'suresh@gmail.com', '9876543222', -21, 'CSE', 3, 8.50);

ALTER TABLE Students
ADD Address VARCHAR(200);

DESC Students;

USE CollegeManagement;

SELECT * FROM Students;

SELECT *
FROM Students
WHERE Department = 'CSE';

SELECT *
FROM Students
WHERE CGPA > 8;

SELECT *
FROM Students
WHERE Age > 20;

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(11, 'Suresh', 'suresh@gmail.com', '9876543220', 21, 'CSE', 3, 8.50);

ALTER TABLE Students
ADD Address VARCHAR(200);

DESC Students;

SELECT * FROM Students;

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department VARCHAR(50),
    HOD VARCHAR(50)
);

INSERT INTO Departments VALUES
(10, 'CSE', 'Dr. Kumar'),
(20, 'ECE', 'Dr. Sharma');

SELECT
    s.Student_ID,
    s.Student_Name,
    d.Department,
    d.HOD
FROM Students s
INNER JOIN Departments d
ON s.Department_ID = d.Department_ID;
