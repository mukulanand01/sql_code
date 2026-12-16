-- There is the first Step to my sql journey
-- I just Create a Database
CREATE DATABASE newanand;

-- Here i am jusing using that databe that i  create it 

USE  newanand;

-- Here i create a table 

CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 gender ENUM('Male', 'Female', 'Other'),
 date_of_birth DATE,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- here i just 

SELECT *  FROM users;

-- here i just selcting its pirtuclar column wise
SELECT gender,name FROM users;

-- now i just change the table name
RENAME TABLE users to muk;





