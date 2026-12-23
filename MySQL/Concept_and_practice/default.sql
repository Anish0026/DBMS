CREATE DATABASE practice;
USE practice;
CREATE TABLE temp(
    name VARCHAR(20),
    age INT,
    salary INT DEFAULT 25000
);
INSERT INTO temp
(name,age,salary)
VALUES
("Anish Senapti",78,30),
("Sayantan Jana",23,default);
select * from temp;
