#normal creation of a table in a database
CREATE DATABASE xyz_company;
USE xyz_company;
CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(20),
    salary INT NOT NULL
);
INSERT INTO employee
(id,name,salary)
VALUES
(101,"Anish Senapti",2987282),
(104,"Ritabrita Maity",3939),
(106,"Anita Senapati",297292972);
SELECT * FROM employee;