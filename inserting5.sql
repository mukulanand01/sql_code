
-- Create a new database named khali
CREATE DATABASE khali;

-- Select the khali database
USE khali;

-- Create a table named kha
CREATE TABLE kha (
    id INT NOT NULL,              -- ID cannot contain NULL values
    name VARCHAR(50) UNIQUE       -- Name must be unique (no duplicates)
);

-- Display all records from the kha table
SELECT * FROM kha;


-- Insert the first record
INSERT INTO kha VALUES ('1', 'anand');

-- Insert multiple records one by one
INSERT INTO kha VALUES ('2', 'mukul');
INSERT INTO kha VALUES ('3', 'rohit');
INSERT INTO kha VALUES ('4', 'priya');
INSERT INTO kha VALUES ('5', 'sneha');
INSERT INTO kha VALUES ('6', 'amit');
INSERT INTO kha VALUES ('7', 'neha');
INSERT INTO kha VALUES ('8', 'rahul');
INSERT INTO kha VALUES ('9', 'pooja');
INSERT INTO kha VALUES ('10', 'vikash');

-- Display all inserted records
SELECT * FROM kha;


-- Add a new column named sallery to the existing table
-- DECIMAL(10,2) stores numbers with 2 digits after the decimal point
ALTER TABLE kha ADD COLUMN sallery DECIMAL(10,2);

-- Insert salary for a new row
-- Since ID and name are not provided, their values will be NULL
INSERT INTO kha (sallery) VALUES ('50000.60');


-- Modify the ID column
-- Set DEFAULT 0 if no ID value is provided
ALTER TABLE kha MODIFY COLUMN id INT NOT NULL DEFAULT 0;

-- Display all records
SELECT * FROM kha;


-- Insert another row with only salary
-- ID will automatically get the default value 0
-- Name will be NULL because no value is provided
INSERT INTO kha (sallery) VALUES ('50000.60');
