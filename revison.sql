
-- Create a new database named newp
CREATE DATABASE newp;

-- Select the newp database
USE newp;


-- Create a table named newpp
CREATE TABLE newpp(
    id INT NOT NULL UNIQUE PRIMARY KEY,
    -- Stores unique ID; NULL and duplicate values are not allowed

    name VARCHAR(50) NOT NULL,
    -- Stores employee names up to 50 characters

    gender ENUM('male','female','other'),
    -- Allows only male, female, or other values

    sallery DECIMAL(10,2),
    -- Stores salary with 2 decimal places

    date_of_birth DATE,
    -- Stores date of birth in YYYY-MM-DD format

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    -- Automatically stores the current date and time
);


-- Insert 10 employee records into the table
INSERT INTO newpp (id, name, gender, sallery, date_of_birth) VALUES
(1,  'Rahul Sharma',  'male',   45000.00, '1998-03-15'),
(2,  'Priya Singh',   'female', 52000.50, '1997-07-22'),
(3,  'Amit Verma',    'male',   38000.00, '1999-11-05'),
(4,  'Sneha Kapoor',  'female', 61000.75, '1996-01-30'),
(5,  'Arjun Mehta',   'male',   47500.00, '1998-09-12'),
(6,  'Pooja Yadav',   'female', 55000.00, '1995-12-18'),
(7,  'Rohan Gupta',   'male',   42000.25, '2000-04-09'),
(8,  'Kiran Das',     'other',  50000.00, '1997-06-27'),
(9,  'Neha Joshi',    'female', 58500.00, '1996-08-14'),
(10, 'Vikram Rao',    'male',   64000.00, '1994-02-03');


-- Display all columns and records
SELECT * FROM newpp;


-- Display only name and id columns
SELECT name, id FROM newpp;


-- Rename the table from newpp to raj
RENAME TABLE newpp TO raj;


-- Add a new column named packagee
ALTER TABLE raj ADD COLUMN packagee DECIMAL(10,2);


-- Display all records including the new column
SELECT * FROM raj;


-- Delete the packagee column from the table
ALTER TABLE raj DROP COLUMN packagee;


-- Display all records after deleting the column
SELECT * FROM raj;


-- Change the name column size from 50 to 150 characters
ALTER TABLE raj MODIFY COLUMN name VARCHAR(150);


-- Display all records
SELECT * FROM raj;


-- Display only the name column
SELECT name FROM raj;


-- Find employees whose gender is male
SELECT * FROM raj WHERE gender = 'male';


-- Find employees whose gender is not male
SELECT * FROM raj WHERE gender <> 'male';


-- != also means NOT EQUAL TO
SELECT * FROM raj WHERE gender != 'male';


-- Find employees whose salary is greater than 50000
SELECT * FROM raj WHERE sallery > 50000;


-- Find employees whose salary is between 50000 and 60000
-- BETWEEN includes both 50000 and 60000
SELECT * FROM raj WHERE sallery BETWEEN 50000 AND 60000;


-- Find employees whose date of birth is NULL
SELECT * FROM raj WHERE date_of_birth IS NULL;


-- Insert a new employee without providing date_of_birth
-- date_of_birth will automatically get NULL
-- created_at will automatically get the current timestamp
INSERT INTO raj(id,name,gender,sallery)
VALUES (11,'adi','female',61000);


-- Find employees whose date of birth is NULL
SELECT * FROM raj WHERE date_of_birth IS NULL;


-- Find employees whose gender is either male or other
SELECT * FROM raj WHERE gender IN ('male','other');


-- Find names that end with the letter A
-- % represents zero or more characters
SELECT * FROM raj WHERE name LIKE '%A';


-- Find names that start with the letter A
SELECT * FROM raj WHERE name LIKE 'A%';


-- Find names containing the letters "mi" anywhere
SELECT * FROM raj WHERE name LIKE '%mi%';


-- Find male employees whose salary is less than 50000
-- AND means both conditions must be TRUE
SELECT * FROM raj WHERE gender = 'male' AND sallery < 50000;


-- Find female employees OR employees whose salary is less than 50000
-- OR means at least one condition must be TRUE
SELECT * FROM raj WHERE gender = 'female' OR sallery < 50000;


-- Sort employees by date of birth in ascending order
-- ASC means oldest date first
-- LIMIT 3 displays only the first 3 records
SELECT * FROM raj ORDER BY date_of_birth ASC LIMIT 3;


-- Display only the first 5 records
SELECT * FROM raj LIMIT 5;


-- Skip the first 5 records and display the next 4 records
SELECT * FROM raj LIMIT 4 OFFSET 5;


-- Skip the first 5 records and display the next 6 records
-- LIMIT 5,6 means OFFSET 5, LIMIT 6
SELECT * FROM raj LIMIT 5,6;
