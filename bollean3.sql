
-- Here, I have created a table named students
-- with three columns: id, name, and is_active.
-- The is_active column stores Boolean values (TRUE or FALSE).

CREATE TABLE students (
    id INT,                  -- Stores integer values
    name VARCHAR(100),       -- Stores names up to 100 characters
    is_active BOOLEAN        -- Stores TRUE or FALSE values
);

-- Insert one record into the students table
INSERT INTO students (id, name, is_active)
VALUES (1, 'Anand', TRUE);

-- Display all records from the students table
SELECT * FROM students;
