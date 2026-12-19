CREATE DATABASE IF NOT EXISTS startersql;
USE startersql;

CREATE TABLE users1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    salary DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM users1;


SELECT * FROM users1 WHERE gender = 'Male';
SELECT * from users1 WHERE salary <'60000' OR gender = 'Female';


SELECT * from users1 WHERE salary > 60000 ORDER BY created_at DESC LIMIT 5;

SELECT * FROM users1 ORDER BY salary DESC;

SELECT * FROM users1 WHERE salary BETWEEN 50000 AND 70000;


SELECT * FROM users1 WHERE name LIKE 'j%';