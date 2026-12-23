                                    # revisiting the foreign keys

CREATE DATABASE college3;
USE college3;
CREATE TABLE student(
    rollno INT PRIMARY KEY,
    name VARCHARACTER(20),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);
INSERT INTO student
(rollno,name,marks,grade,city)
VALUES
(1,"Anish Senapati",97,"A","Bagnan"),
(2,"Ritabrita Maity",90,"A","Pram Bazar"),
(3,"Ram Charan",80,"B","Keshwali"),
(4,"Candy Singh",77,"C","Kolkata"),
(5,"Akash Gupta",12,"F","Asmanipur"),
(6,"Samchandra Bhogi",67,"D","Behala");
CREATE TABLE dept(
    id INT PRIMARY key,
    subject VARCHAR(40)
);
CREATE TABLE teachers(
    id INT PRIMARY KEY,
    name VARCHAR(40),
    sub_id INT,
    FOREIGN KEY(sub_id) REFERENCES dept(id)
    ON UPDATE CASCADE  # Cascading for FK
    ON DELETE CASCADE
);
INSERT INTO dept (id,subject) VALUES (01,"Object Oriented Programming"),
(02,"Machine Learning"),
(03,"Probablity and Statictics"),
(04,"Cloud Computing"),
(05,"Operating System"),
(06,"Introduction to Industrial Management");
update dept set id = 09 where id = 02;
INSERT INTO teachers (id,name,sub_id) VALUES (101,"Susovon Das",01),
(102,"Apurbo Roy",02),
(103,"Shivam Manna",03),
(104,"Suman Biswas",04),
(105,"Lab kumar Modi",05),
(106,"Sundarya Biswas",06);
SELECT * FROM teachers;

                                                      





