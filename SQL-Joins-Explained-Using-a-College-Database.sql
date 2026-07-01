-- DATE : 01.07.2026 --
CREATE DATABASE college_db;
USE college_db;

-- Parent Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Child Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    dept_id INT,
    mentor_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);
INSERT INTO Department VALUES
(1,'Computer'),
(2,'Mechanical'),
(3,'Civil'),
(4,'Electrical'),
(5,'IT');

INSERT INTO Student VALUES
(101,'Amit',1,NULL),
(102,'Priya',2,101),
(103,'Rohit',1,101),
(104,'Sneha',3,102),
(105,'Karan',5,103),
(106,'Pooja',4,102);
-- 1. Self Join--
SELECT
s1.student_name AS Student,
s2.student_name AS Mentor
FROM Student s1
LEFT JOIN Student s2
ON s1.mentor_id = s2.student_id;
-- 2. Cross Join --
SELECT
s.student_name,
d.dept_name
FROM Student s
CROSS JOIN Department d;
-- 3. Outer Join --
SELECT s.student_name, d.dept_name
FROM Student s
LEFT JOIN Department d
ON s.dept_id = d.dept_id

UNION

SELECT s.student_name, d.dept_name
FROM Student s
RIGHT JOIN Department d
ON s.dept_id = d.dept_id;