
-- Create a new database named alok
CREATE DATABASE alok;

-- Select the alok database
USE alok;


-- Create a table named aok
CREATE TABLE aok(
    id INT NOT NULL UNIQUE, 
    -- Stores integer values; NULL and duplicate IDs are not allowed

    name VARCHAR(10),
    -- Stores names up to 10 characters

    email VARCHAR(100) UNIQUE NOT NULL,
    -- Stores email addresses; NULL and duplicate emails are not allowed

    gender ENUM('male','female','other') NOT NULL,
    -- Allows only male, female, or other values

    is_active BOOLEAN,
    -- Stores TRUE (1) or FALSE (0)

    sallary DECIMAL(10,2),
    -- Stores salary values with 2 decimal places

    date_of_birth DATE,
    -- Stores date of birth in YYYY-MM-DD format

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    -- Automatically stores the current date and time
);


-- Display all columns and records from aok
SELECT * FROM aok;


-- Display only gender and email columns
SELECT gender, email FROM aok;


-- Rename the table from aok to mok
RENAME TABLE aok TO mok;


-- Display all records from the renamed table
SELECT * FROM mok;


-- Add a new column named wife
ALTER TABLE mok ADD COLUMN wife VARCHAR(50);

-- Display the updated table
SELECT * FROM mok;


-- Remove the wife column from the table
ALTER TABLE mok DROP COLUMN wife;

-- Display the table after removing the column
SELECT * FROM mok;


-- Change the email column size from VARCHAR(100) to VARCHAR(200)
ALTER TABLE mok MODIFY COLUMN email VARCHAR(200);


-- Move the created_at column to the first position
ALTER TABLE mok MODIFY COLUMN created_at TIMESTAMP FIRST;


-- Display the final table structure and records
SELECT * FROM mok;
