-- 1. Create a database and table
CREATE DATABASE IF NOT EXISTS practice;
USE practice;

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    branch VARCHAR(20),
    cgpa DECIMAL(3,2),
    city VARCHAR(30)
);

-- 2. INSERT (add data)
INSERT INTO students (name, branch, cgpa, city) VALUES
('Mukul', 'CSE', 8.07, 'Mohali'),
('Aman',  'ECE', 7.50, 'Patna'),
('Riya',  'CSE', 8.90, 'Delhi'),
('Sohan', 'ME',  6.80, 'Ranchi');

-- 3. SELECT (read data)
SELECT * FROM students;
SELECT name, cgpa FROM students WHERE branch = 'CSE';
SELECT * FROM students ORDER BY cgpa DESC;





UPDATE students  SET name = 'muk' , branch = 'ECE' WHERE id = 1;

SELECT * FROM students;


UPDATE students SET cgpa = 8.2 WHERE id = 4;


UPDATE students SET city = 'hajipur';

SELECT * FROM students ;





CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30)
);

INSERT INTO employees (emp_name, department, salary, city) VALUES
('Rahul', 'IT', 50000, 'Patna'),
('Neha', 'HR', 40000, 'Delhi'),
('Karan', 'IT', 60000, 'Mohali'),
('Pooja', 'Sales', 35000, 'Ranchi');

SELECT * FROM employees;

UPDATE employees SET salary = 10586 WHERE emp_id = 3;

SELECT * FROM employees;

UPDATE employees SET emp_name = 'mukul' , department = 'cse' WHERE emp_id = 1;


SELECT * FROM employees;


UPDATE employees SET salary = 40000 WHERE salary < 400000;

UPDATE employees SET salary = salary + 1000 WHERE salary < 50000;

SELECT * FROM employees;

UPDATE employees SET salary = 10;

SELECT * FROM employees;



DELETE FROM employees WHERE city ='mohali';

SELECT * FROM employees;


DELETE from employees WHERE salary = 10;

SELECT * FROM employees;



INSERT INTO employees (emp_name, department, salary, city) VALUES
('Amit', 'IT', 45000, 'Patna'),
('Sneha', 'HR', 38000, 'Delhi'),
('Vikas', 'Sales', 32000, 'Mohali'),
('Priya', 'Finance', 52000, 'Ranchi'),
('Rohan', 'IT', 70000, 'Chandigarh'),
('Anjali', 'HR', 42000, 'Patna'),
('Deepak', 'Finance', 48000, 'Delhi'),
('Kavita', 'Sales', 36000, 'Mohali'),
('Manish', 'IT', 58000, 'Ranchi'),
('Simran', 'Finance', 61000, 'Chandigarh');


SELECT * FROM employees;


DELETE FROM employees;

SELECT * FROM employees;

DROP Table employees;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30)
);

INSERT INTO employees (emp_name, department, salary, city) VALUES
('Rahul', 'IT', 50000, 'Patna'),
('Neha', 'HR', 40000, 'Delhi'),
('Karan', 'IT', 60000, 'Mohali'),
('Pooja', 'Sales', 35000, 'Ranchi'),
('Amit', 'IT', 45000, 'Patna'),
('Sneha', 'HR', 38000, 'Delhi'),
('Vikas', 'Sales', 32000, 'Mohali'),
('Priya', 'Finance', 52000, 'Ranchi'),
('Rohan', 'IT', 70000, 'Chandigarh'),
('Anjali', 'HR', 42000, 'Patna'),
('Deepak', 'Finance', 48000, 'Delhi'),
('Kavita', 'Sales', 36000, 'Mohali'),
('Manish', 'IT', 58000, 'Ranchi'),
('Simran', 'Finance', 61000, 'Chandigarh');

SELECT * FROM employees;





-- 4. UPDATE (modify data)
-- Change one row
UPDATE students SET city = 'Chandigarh' WHERE id = 1;

-- Change multiple columns
UPDATE students SET branch = 'IT', cgpa = 8.20 WHERE name = 'Aman';

-- Change many rows by condition (add 0.1 to CGPA of all CSE students)
UPDATE students SET cgpa = cgpa + 0.10 WHERE branch = 'CSE';

-- 5. DELETE (remove data)
DELETE FROM students WHERE id = 4;

-- 6. ALTER (change table structure)
ALTER TABLE students ADD COLUMN email VARCHAR(100);
ALTER TABLE students MODIFY COLUMN name VARCHAR(80);
ALTER TABLE students DROP COLUMN email;

-- 7. Other useful commands
SELECT COUNT(*) FROM students;
SELECT branch, AVG(cgpa) FROM students GROUP BY branch;
TRUNCATE TABLE students;   -- deletes all rows, keeps the table
DROP TABLE students;       -- deletes the whole table