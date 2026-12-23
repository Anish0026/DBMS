                                                  # the usage of the ALTER
CREATE DATABASE college4;
USE college4;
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

SELECT * FROM student;
# usage of the ALTER
ALTER TABLE student ADD COLUMN age INT NOT NULL DEFAULT 20;
ALTER TABLE student MODIFY age VARCHAR(2);
ALTER table student CHANGE age student_age INT;
ALTER TABLE student DROP COLUMN city;
INSERT into student VALUES (7,"Anita Senapati",89,"A",100);

ALTER TABLE student RENAME cemk_student;

SELECT * FROM cemk_student;

# usage of the TRUNCATE
TRUNCATE TABLE cemk_student;

drop TABLE cemk_student;






