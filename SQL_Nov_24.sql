use STRINGFNS;
use customer;
show databases;
select * from STRINGFNS;
select trim('  I AM ANU  ') AS TRIMED_TEXT;

select lpad(cust_name,10,'*') as left_pad from customers;
select rpad(cust_name,10,'#') as right_pad from customers;
show tables;
select cust_name, email as EMAIL, substring(email,2,4) as EMAIL_strt from customers;
