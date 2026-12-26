-- Create a new database for practice
CREATE DATABASE com;

-- Switch to that database
USE com;

-- A small table to store people and their salaries
CREATE TABLE com1 (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, -- unique ID, MySQL can fill it automatically
    name VARCHAR(50), -- person's name (up to 50 characters)
    salary DECIMAL(10, 2) -- salary with 2 decimal places
);

-- Add one sample record
INSERT INTO com1 VALUES (1, 'muku', 500);

-- See everything in the table
SELECT * FROM com1;

-- See only the person whose ID is 1
SELECT id, name, salary FROM com1 WHERE id = 1;

-- Turn autocommit off, so changes aren't saved permanently on their own
SET autocommit = 0;

-- Give muku a big raise (still temporary)
UPDATE com1 SET salary = 100000 WHERE id = 1;

-- The salary shows 100000 for now
SELECT * FROM com1 WHERE id = 1;

-- Changed our mind, so undo the update
ROLLBACK;

-- The salary is back to 500
SELECT * FROM com1 WHERE id = 1;

-- Turn autocommit back on for normal working
SET autocommit = 1;