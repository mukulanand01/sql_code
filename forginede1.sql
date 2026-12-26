-- Let's start with a fresh database for our college
CREATE DATABASE IF NOT EXISTS college_db;

USE college_db;

-- First, the courses table (the "parent")
CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL
);

-- Next, the learners table (the "child")
-- course_id tells us which course each learner has joined
CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    learner_name VARCHAR(50) NOT NULL,
    course_id INT,

-- This foreign key only allows courses that actually exist
CONSTRAINT fk_learner_course
        FOREIGN KEY (course_id)
        REFERENCES courses (id)
);

-- Add some courses
INSERT INTO
    courses (id, course_name)
VALUES (1, 'Java'),
    (2, 'Python'),
    (3, 'SQL');

-- Now add learners and connect them to their courses
INSERT INTO
    learners (
        learner_id,
        learner_name,
        course_id
    )
VALUES (101, 'Rohit', 1),
    (102, 'Sneha', 2),
    (103, 'Aman', 1),
    (104, 'Priya', 3),
    (105, 'Vikas', 2);

-- Who is learning Java? (Java's id is 1)
SELECT * FROM learners WHERE course_id = 1;

-- Let's remove the foreign key and see what changes
ALTER TABLE learners DROP FOREIGN KEY fk_learner_course;

-- Check the table structure: the FOREIGN KEY line should be gone
SHOW CREATE TABLE learners;

-- Course 99 doesn't exist, but this still works because nothing is checking
INSERT INTO
    learners (
        learner_id,
        learner_name,
        course_id
    )
VALUES (106, 'Test', 99);

-- Clean up that test row
DELETE FROM learners WHERE learner_id = 106;

-- Take a look at our learners
SELECT * FROM learners;

-- Put the foreign key back
ALTER TABLE learners
ADD CONSTRAINT fk_us FOREIGN KEY (course_id) REFERENCES courses (id);

-- This would fail now, since course 89 doesn't exist (uncomment to try)
-- INSERT INTO learners VALUES (107, 'Test', 89);

-- Let's replace it with a smarter version:
-- if a course is deleted, its learners get deleted too
ALTER TABLE learners DROP FOREIGN KEY fk_us;

ALTER TABLE learners
ADD CONSTRAINT fk_use FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE;

-- Delete the Java course
DELETE FROM courses WHERE id = 1;

-- Rohit and Aman should be gone now
SELECT * FROM learners;