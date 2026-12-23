CREATE DATABASE college;
USE college;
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

# select usage
SELECT name,marks FROM student;
SELECT name,city FROM student;

# usage of the where clause and the opearators
SELECT * FROM student WHERE name="Anish Senapati";
SELECT * FROM student WHERE marks>80;
SELECT * FROM student WHERE marks BETWEEN 70 AND 90;
SELECT * FROM student WHERE city NOT IN ("Kolkata","Bagnan");

# usage of the limit clause
SELECT * FROM student LIMIT 4;
SELECT name,grade FROM student limit 4;

# usage of the order by clause
SELECT * From student  ORDER BY name,city ASC; #ASC
SELECT * From student  ORDER BY marks DESC LIMIT 3; #DESC

# usage of the aggregation functions
SELECT MAX(marks) FROM student;
SELECT AVG(marks) FROM student;
SELECT COUNT(name) FROM student;

# usage of the  group by clause
select city,COUNT(name) AS no_of_studnt_in_each_city FROM student GROUP BY city;
select city,name,COUNT(name) AS no_of_studnt_in_each_city FROM student GROUP BY city,name;
select city,name, MAX(marks) AS maximum_marks,COUNT(name) AS no_of_studnt_in_each_city FROM student GROUP BY city,name;

# usage of the having clause
SELECT city,name,count(name) AS student_with_90_above_marks FROM student GROUP BY city,name HAVING max(marks) > 90;
# SELECT count(name) AS student_with_90_above_marks,city,name FROM student GROUP BY city,name HAVING max(marks) > 80;

# the general order of the clauses 
SELECT name 
FROM student
WHERE grade = "A"
GROUP BY name
having MAX(marks)>80
ORDER BY name DESC;

                                                    # The table realated quaries
# the usage of the update 

UPDATE student SET grade="O" WHERE grade="A";
UPDATE student SET marks = marks + 1 ;
SELECT * FROM student;

# usage of the delete in TABLE
DELETE FROM student WHERE marks < 20;
DELETE FROM student; # delete the entire data from the TABLE

