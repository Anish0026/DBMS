# the problem is to find the avg marks in each city in ascending order
CREATE DATABASE college2;
USE college2;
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
("100","Anish Senapati",97,"A","Bagnan"),
("101","Ritabrita Maity",90,"A","Pram Bazar"),
("102","Ram Charan",80,"B","Keshwali"),
("103","Candy Singh",77,"C","Kolkata"),
("104","Akash Gupta",12,"F","Asmanipur"),
("105","Samchandra Bhogi",67,"D","Behala");
SELECT * FROM student;

SELECT city, AVG(marks) AS avg_marks_of_each_city FROM student GROUP BY city ORDER BY city ASC;
SELECT grade,count(name) AS group_of_students FROM student GROUP BY grade ORDER BY grade;
