-- Create the database "funct" only if it does not already exist
CREATE DATABASE IF NOT EXISTS funct;

-- Select this database for all the following queries
USE funct;

-- Create a table named "users"
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,       -- Unique ID, generated automatically
    name VARCHAR(100) NOT NULL,              -- Name (cannot be empty)
    email VARCHAR(100) UNIQUE,               -- Email (no duplicates allowed)
    gender ENUM('Male', 'Female', 'Other'),  -- Only one of these three values
    date_of_birth DATE,                      -- Format: YYYY-MM-DD
    salary DECIMAL(10,2),                    -- Up to 10 digits, 2 after the decimal point
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- Time when the row was added
);

-- Insert 10 records (id and created_at are filled automatically)
INSERT INTO users
(name, email, gender, date_of_birth, salary)
VALUES
('Anand', 'anand@gmail.com', 'Male', '2005-02-16', 45000.50),
('Rahul', 'rahul@gmail.com', 'Male', '2002-05-20', 35000.00),
('Priya', 'priya@gmail.com', 'Female', '2003-08-15', 55000.75),
('Sneha', 'sneha@gmail.com', 'Female', '2001-11-10', 60000.00),
('Amit', 'amit@gmail.com', 'Male', '2000-01-25', 25000.50),
('Neha', 'neha@gmail.com', 'Female', '2004-06-12', 40000.00),
('Rohit', 'rohit@gmail.com', 'Male', '1999-09-05', 75000.00),
('Pooja', 'pooja@gmail.com', 'Female', '2002-12-18', 50000.25),
('Vikash', 'vikash@gmail.com', 'Male', '2003-04-22', 30000.00),
('Mukul', 'mukul@gmail.com', 'Male', '2001-07-30', 65000.50);

-- Show all rows and columns
SELECT * FROM users;

-- COUNT(*): total number of rows (Output: 10)
SELECT COUNT(*) FROM users;

-- MIN(): lowest salary (Output: 25000.50)
SELECT MIN(salary) AS min_sal FROM users;

-- MAX(): highest salary (Output: 75000.00)
SELECT MAX(salary) AS max_sal FROM users;

-- AVG(): average salary (Output: 48000.25)
SELECT AVG(salary) AS avg_sal FROM users;

-- SUM(): total of all salaries (Output: 480002.50)
SELECT SUM(salary) AS sum_sal FROM users;

-- GROUP BY: average salary for each gender
-- (Male: about 45833.58, Female: 51250.25)
SELECT gender, AVG(salary) AS avg_salary FROM users GROUP BY gender;


-- STRING FUNCTIONS

-- LENGTH(): length of each name in bytes (same as characters for English letters)
SELECT name, LENGTH(name) AS nam_len FROM users;

-- LOWER(): convert name to lowercase
SELECT name, LOWER(name) AS low_name FROM users;

-- UPPER(): convert name to uppercase
SELECT name, UPPER(name) AS up_name FROM users;

-- CONCAT(): join name and email with '-' for male users
-- ('male' also matches 'Male' with MySQL's usual case-insensitive setting)
SELECT CONCAT(name, '-', email) AS user_cont FROM users WHERE gender = 'male';


-- DATE AND TIME FUNCTIONS

-- NOW(): current date and time
SELECT NOW();

-- YEAR(): get the birth year from date_of_birth
SELECT name, YEAR(date_of_birth) AS birth_year FROM users;

-- MONTH(): get the birth month as a number (1-12)
SELECT name, MONTH(date_of_birth) AS birth_month FROM users;

-- DAY(): get the day of the month (1-31)
SELECT name, DAY(date_of_birth) AS day_birth FROM users;

-- DATEDIFF(): number of days from date of birth to today
SELECT name, DATEDIFF(CURDATE(), date_of_birth) AS days_lived FROM users;

-- TIMESTAMPDIFF(): age in completed years
SELECT name, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age FROM users;


-- MATHEMATICAL FUNCTIONS

-- ROUND(): round salary to 1 decimal place (Output: 45000.5)
SELECT ROUND(salary, 1) FROM users WHERE id = 1;

-- Show the full table to compare values
SELECT * FROM users;

-- FLOOR(): round down to the nearest whole number (Output: 55000)
SELECT FLOOR(salary) AS new_sal FROM users WHERE id = 3;

SELECT * FROM users;

-- CEIL(): round up to the nearest whole number (Output: 65001)
SELECT CEIL(salary) FROM users WHERE id = 10;

SELECT * FROM users;

-- MOD(): remainder of id divided by 2 (0 = even, 1 = odd)
SELECT id, MOD(id, 2) FROM users ORDER BY id ASC;


-- CONDITIONAL FUNCTION

-- IF(condition, value_if_true, value_if_false): 'Yes' for males, otherwise 'No'
SELECT name, gender, IF(gender = 'male', 'Yes', 'No') AS new_gen FROM users;