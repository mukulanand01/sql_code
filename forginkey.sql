CREATE DATABASE IF NOT EXISTS fog;

USE fog;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    street VARCHAR(255),
    city VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

INSERT INTO users (name) VALUES ('Anand'), ('Rahul'), ('Priya');

INSERT INTO
    addresses (user_id, street, city)
VALUES (1, 'MG Road', 'Patna'),
    (2, 'Sector 17', 'Chandigarh'),
    (3, 'Main Road', 'Delhi');

SELECT * FROM users;
SELECT * FROM addresses;