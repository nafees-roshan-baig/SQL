use sladb;
select stu_name,join_date, year(join_date) as year_joined from students;
select stu_name, month(join_date) as month_joined from students;
select stu_name, day(join_date) as day_joined from  students;
select * from students;
select datediff('2025-12-31','2024-12-31') as day_left;
select timediff('12:12:34','16:23:45') as time_left;

select stu_name, timestampdiff(year,join_date,now()) as years_completed from students;
select stu_name, timestampdiff(month,join_date,now()) as months_cmpt from students;
select stu_name, timestampdiff(day,join_date,now()) as days_cmpt from students;


select date_format('2025-02-15','%d-%m-%y') ;
select date_format('2025-02-15','%d/%m/%y') ;
select date_format('2025-02-15','%M-%Y');

select date_format('2025-02-15 14:30:45','%d-%m-%y %h:%i:%s %p');

create database if not exists STRINGFNS;

create table customers (
cust_id int primary key auto_increment,
cust_name varchar(30),
email varchar(50),
city varchar(30)
);

insert into customers(cust_name,email,city) values
('Anu', 'anu123@gmail.com', 'Chennai'),
('Ravi', 'ravi_99@gmail.com', 'Delhi'),
('Priya', 'priya.p@gmail.com', 'Mumbai'),
('Kiran', 'kiran001@gmail.com', 'Kochi'),
('Suresh', 'suresh2002@gmail.com', 'Bangalore') ;

select * from customers;

select cust_name , replace(email,'gmail','yahoo') as new_email from customers;

select concat(cust_name,'-',city) as customer_details from customers;

select upper(cust_name) as name_in_uppercase from customers;
select lower(cust_name) as name_in_lowercase from customers;