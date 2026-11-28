CREATE DATABASE if not exists StudentDB;
USE StudentDB;
CREATE TABLE Students (
student_id INT PRIMARY KEY,
student_name VARCHAR(50),
dept_id INT,
marks INT
);

INSERT INTO Students VALUES
(1,'A',101,85),
(2,'B',102,72),
(3,'C',101,91),
(4,'D',103,68),
(5,'E',102,88),
(6,'F',103,75),
(7,'G',101,60),
(8,'H',102,95);
select * from Students;

CREATE TABLE Departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

INSERT INTO Departments VALUES

(101,'Computer Science'),

(102,'Commerce'),

(103,'Mathematics');

CREATE TABLE Courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
dept_id INT
);

INSERT INTO Courses VALUES
(1,'Python',101),
(2,'SQL',101),
(3,'Accounting',102),
(4,'Statistics',103);

#Find students who scored more than the average marks.
select student_name,marks from students where marks > (select avg(marks) from students);

#Find students who scored less than the highest mark.
select student_name, marks from students where marks < (select max(marks) from students);

#Find students whose marks are equal to the minimum marks.
select student_name,marks from students where marks = (select min(marks) from students);

#Find students scoring above 80 but below the highest mark.
select student_name,marks from students where marks > 80 and marks < (select max(marks) from students);

#Find students belonging to departments available in the Departments table.
