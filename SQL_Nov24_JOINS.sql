create database joins_db;
use joins_db;
create table students (
student_id int primary key,
student_name varchar(50)
);

create table marks(
student_id int,
marks int,
foreign key (student_id) references students(student_id)
);

insert into students(student_id,student_name) values
(1,'A'),
(2,'B'),
(3,'C'),
(4,'D');

insert into marks(student_id,marks) values 
(1,90),
(2,85),
(4,75);

select * from students;
select * from marks;

select students.student_id,students.student_name,marks.marks from students inner join marks on students.student_id = marks.student_id;
select students.student_id,students.student_name,marks.marks from students left join  marks on students.student_id = marks.student_id;
select students.student_id,students.student_name,marks.marks from students right join  marks on students.student_id = marks.student_id;

select students.student_id,students.student_name,marks.marks from students left join  marks on students.student_id = marks.student_id union
select students.student_id,students.student_name,marks.marks from students right join  marks on students.student_id = marks.student_id;

select students.student_id,students.student_name,marks.marks from students left join  marks on students.student_id = marks.student_id union all


select students.student_id,students.student_name,marks.marks from students right join  marks on students.student_id = marks.student_id;


create table employees(
emp_id int primary key,
emp_name varchar(50),
manager_id int
);

insert into employees values
(1,'A',null),
(2,'B',1),
(3,'C',1),
(4,'D',2);

select * from employees;
# SELF JOIN
select E1.emp_name as employee, E2.emp_Name as manager from employees E1  left join employees E2 on E1.manager_id = E2.emp_id;

#CROSS JOIN 
select students.student_name, marks.marks from students cross join marks;

select * from students;