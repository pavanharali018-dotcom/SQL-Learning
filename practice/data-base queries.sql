
-- SQL Learning - Video 8: Database Queries

-- 1. Create Database
CREATE DATABASE college;

-- 2. Select Database
USE college;

-- 3. Create Student Table
CREATE TABLE student (
    roll_no INT,
    name VARCHAR(30),
    age INT
);

-- 4. Insert a Single Record
INSERT INTO student
VALUES (101, 'Pavan', 20);

-- 5. Insert Multiple Records
INSERT INTO student
VALUES
(101, 'Pavan', 20),
(102, 'Rahul', 21),
(103, 'Ananya', 19);

-- 6. Insert Using Specific Column Names
INSERT INTO student (roll_no, name, age)
VALUES (104, 'Kiran', 20);

-- 7. Display All Records
SELECT * FROM student;
