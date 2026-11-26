create database subquery_db;
use subquery_db;

create table employees (
emp_id int primary key,
emp_name varchar(50),
dept_id int,
salary int
);

select * from employees;

INSERT INTO employees VALUES
(1,'A', 101, 30000),
(2,'B', 201, 45000),
(3,'C', 101, 50000),
(4,'D', 301, 28000),
(5,'E', 201, 60000);

CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

INSERT INTO departments VALUES
(101,'HR'),
(201,'Finance'),
(301,'IT');

select * from departments;

-- Single-Row Subquery -- >Find employees who earn
-- more than the average salary.

select emp_name, salary from employees where salary > (select avg(salary) from employees);


-- Multi-Row Subquery -- > Find employees who work
-- in departments that exist in the departments table.

select emp_name,dept_id from employees where dept_id in (select dept_id from departments);

select emp_name,dept_id,salary from employees emp1 where salary >=(select avg(salary) from employees emp2 where emp1.dept_id = emp2.dept_id);


