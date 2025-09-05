CREATE DATABASE regexg;
USE regexg;

CREATE TABLE employees(id INT, name VARCHAR(20), salary INT, designation VARCHAR(30));
INSERT INTO employees VALUES
(1, 'rohit', 90000, 'HR'),
(2, 'ram', 70000, 'Backend-Developer'),
(3, 'anil', 50000, 'DEVELOPER'),
(4, 'xyz', 100000, 'DESIGNER'),
(5, 'rahul', 40000, 'UX Designer');

insert into employees(id,name, salary, designation) values(12, 'shekhar',20000, 'Trainee');
SELECT * FROM employees;

select name from employees where id = 3;

select name from employees where salary >= 50000;
select * from employees where salary = 100000;

# for not equal 

select * from employees where salary <> 50000;

# logical operators ....and, or, not

