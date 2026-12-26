-- 1. Naya database
CREATE DATABASE IF NOT EXISTS campus_hub;
USE campus_hub;

-- 2. Parent table: departments
CREATE TABLE academic_branches (
    branch_id   INT PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL
);

-- 3. Child table: students
CREATE TABLE campus_scholars (
    scholar_id   INT PRIMARY KEY,
    scholar_name VARCHAR(50) NOT NULL,
    branch_id    INT,
    CONSTRAINT fk_scholar_branch
        FOREIGN KEY (branch_id)
        REFERENCES academic_branches (branch_id)
);

-- 4. Branches ka data
INSERT INTO academic_branches (branch_id, branch_name) VALUES
    (1, 'CSE'),
    (2, 'ECE'),
    (3, 'Mechanical');

-- 5. Students ka data
INSERT INTO campus_scholars (scholar_id, scholar_name, branch_id) VALUES
    (101, 'Amit', 1),
    (102, 'Priya', 2),
    (103, 'Rahul', 1),
    (104, 'Neha', 3),
    (105, 'Karan', 2);

    SELECT * FROM campus_scholars WHERE branch_id = 1;

-- 6. CSE ke students nikalo
