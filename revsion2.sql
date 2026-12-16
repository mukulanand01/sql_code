
-- Create a new database named second
CREATE DATABASE second;

-- Select the second database
USE second;

-- Create a table named ani
CREATE TABLE ani (
    id INT NOT NULL,              -- Stores integer values; NULL is not allowed
    name VARCHAR(50) UNIQUE       -- Stores names; duplicate names are not allowed
);

-- Display all records from the ani table
SELECT * FROM ani;


-- Explanation:
-- Here, I have created a database named second.
-- Then, I selected that database.
-- After that, I created a table named ani
-- with two columns: id and name.
-- Finally, I displayed all records from the table.
