-- Create a new database named tec
CREATE DATABASE tec;

-- Select the tec database
USE tec;


-- Create a table named tecn
CREATE TABLE tecn(
    id INT UNIQUE PRIMARY KEY,
    -- Stores unique ID; PRIMARY KEY does not allow NULL or duplicate values

    name VARCHAR(50) NOT NULL UNIQUE,
    -- Stores names up to 50 characters
    -- NOT NULL means name cannot be empty
    -- UNIQUE means duplicate names are not allowed

    email VARCHAR(50) UNIQUE,
    -- Stores email addresses; duplicate emails are not allowed

    gender ENUM('male','female'),
    -- Allows only male or female values

    date_of_birth DATE
    -- Stores date of birth in YYYY-MM-DD format
);


-- Display all records from the tecn table
SELECT * FROM tecn;


-- Insert one complete student record
INSERT INTO tecn
VALUES ('1','mukul','anad@gmail.com','male','2005-02-16');


-- Display all records
SELECT * FROM tecn;


-- Insert a record by specifying only id and name
-- Other columns will automatically get NULL values
INSERT INTO tecn(id,name)
VALUES ('2','khushi');


-- Display all records
SELECT * FROM tecn;


-- Insert multiple student records at once
INSERT INTO tecn VALUES 
(3, 'Rahul', 'rahul@gmail.com', 'male', '2004-05-12'),
(4, 'Priya', 'priya@gmail.com', 'female', '2003-08-21'),
(5, 'Amit', 'amit@gmail.com', 'male', '2005-01-15'),
(6, 'Neha', 'neha@gmail.com', 'female', '2004-11-09'),
(7, 'Rohit', 'rohit@gmail.com', 'male', '2003-06-25'),
(8, 'Anjali', 'anjali@gmail.com', 'female', '2005-03-18'),
(9, 'Karan', 'karan@gmail.com', 'male', '2004-09-14'),
(10, 'Pooja', 'pooja@gmail.com', 'female', '2003-12-05');


-- Display all student records
SELECT * FROM tecn;


-- Insert multiple records by specifying only three columns
-- gender and date_of_birth will automatically get NULL values
INSERT INTO tecn(id,name,email) VALUES
(11, 'Vikas', 'vikas@gmail.com'),
(12, 'Simran', 'simran@gmail.com'),
(13, 'Arjun', 'arjun@gmail.com'),
(14, 'Sneha', 'sneha@gmail.com'),
(15, 'Ravi', 'ravi@gmail.com'),
(16, 'Kavita', 'kavita@gmail.com'),
(17, 'Deepak', 'deepak@gmail.com'),
(18, 'Meena', 'meena@gmail.com'),
(19, 'Sahil', 'sahil@gmail.com'),
(20, 'Nisha', 'nisha@gmail.com');


-- Display all final records
SELECT * FROM tecn;