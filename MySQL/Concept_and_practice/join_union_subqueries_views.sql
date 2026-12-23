# usage of the join in sql

# Inner join

CREATE DATABASE join_practice;
USE join_practice;
CREATE TABLE student(
    Student_id INT PRIMARY KEY,
    name VARCHARACTER(20),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);
INSERT INTO student
(student_id,name,marks,grade,city)
VALUES
(101,"Anish Senapati",97,"A","Bagnan"),
(102,"Ritabrita Maity",90,"A","Pram Bazar"),
(103,"Ram Charan",80,"B","Keshwali"),
(104,"Candy Singh",77,"C","Kolkata"),
(105,"Akash Gupta",12,"F","Asmanipur"),
(106,"Samchandra Bhogi",67,"D","Behala");

CREATE TABLE course(
    Student_id INT PRIMARY KEY,
    course_name VARCHAR(20)
);
INSERT INTO course
(student_id,course_name)
VALUES
(104,"OOPS"),
(102,"ML"),
(109,"MATHS"),
(105,"IIM"),
(111,"OS"),
(106,"CC");

SELECT * FROM student INNER JOIN course ON student.student_id=course.student_id;

# outer join

# left join
SELECT * FROM student LEFT JOIN course ON student.student_id=course.student_id;

# right join
SELECT * FROM student RIGHT JOIN course ON student.student_id=course.student_id;

# full join
SELECT * FROM student LEFT JOIN course ON student.student_id=course.student_id
UNION
SELECT * FROM student RIGHT JOIN course ON student.student_id=course.student_id;

# left exclusive join
SELECT * FROM student LEFT JOIN course ON student.student_id=course.student_id WHERE course.student_id IS NULL;
# right exclusive join
SELECT * FROM student RIGHT JOIN course ON student.student_id=course.student_id WHERE student.student_id IS NULL;

# full exclusive join
SELECT * FROM student LEFT JOIN course ON student.student_id=course.student_id WHERE course.student_id IS NULL
UNION
SELECT * FROM student RIGHT JOIN course ON student.student_id=course.student_id WHERE student.student_id IS NULL;

# self join
CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    manager_id INT
);

INSERT INTO Employee (id, name, manager_id) VALUES
(101, 'adam', 103),
(102, 'bob', 104),
(103, 'casey', NULL),
(104, 'donald', 103);

SELECT * FROM Employee as a JOIN Employee as b ON a.id=b.manager_id;
SELECT a.name as manager_name,b.name as employee FROM Employee as a JOIN Employee as b ON a.id=b.manager_id;

                                                    # UNION

SELECT name FROM student UNION SELECT name FROM Employee;

# union all - it works with duplicates and union also

SELECT name FROM Employee UNION ALL SELECT name FROM Employee;

                                                    # sql sub queries
# find the students who have the marks that bigger than the avg marks of the all students    
# using with where                                            
SELECT name,marks FROM student
WHERE marks >(SELECT AVG(marks) FROM student);

#find the student who has the even roll number only
SELECT name,student_id FROM student
WHERE  student_id IN (SELECT student_id from student where student_id%2=0);

# find the max marks from the student kolkata
#using with from
SELECT MAX(marks) FROM (SELECT * FROM student where city="Kolkata") as max_marks;

# or we can use 
SELECT MAX(marks) FROM student WHERE city="kolkata";
# or we can use 
SELECT MAX(marks) AS max_marks_of_the_city,name AS students_with_higest_marks FROM student 
WHERE name in(SELECT name FROM student where city="kolkata") GROUP BY name;

                                                # MySQL views
CREATE VIEW view1 AS
SELECT student_id,name FROM student;

SELECT * FROM view1;