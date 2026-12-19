CREATE DATABASE qu;
USE qu;

CREATE TABLE que (
    id INT PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    date_of_birth DATE,
    sallery DECIMAL(10,2)

)

SELECT * FROM que;

ALTER TABLE que  RENAME to pue;

SELECT * FROM pue;

INSERT INTO pue VALUES ('1','mukul','muk@021gmail.com','2005-02-16','5000.00')

SELECT * FROM pue;

ALTER TABLE pue MODIFY COLUMN email VARCHAR(100) NOT NULL DEFAULT 'unknpown';


SELECT * FROM pue;



INSERT INTO pue(id,name) VALUES ('2','anand')