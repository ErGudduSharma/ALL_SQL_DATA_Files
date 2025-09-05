create database regex;
show databases;
use regex;

create table employees(id int, e_name varchar(5), salary int);
insert into employees values(1, 'rohit', 90000);
insert into employees values (2, 'ram', 70000), (3, 'anil', 50000), (4, 'xyz', 100000);
insert into employees values (5, 'rahul', 40000);
insert into employees values (6, 'raj', 2000), (7, 'abc', 300000), (8, 'hey', 10000);
select * from employees where salary >  50000;


create database hospital;
use hospital;
show databases;

create table patients (Patient_id int, Name varchar(10), Age int , Gender varchar(7),Contact_number varchar(11),Addresh varchar(8));
insert into patients values (1, 'Rahul', 20,  'Male','8279239155','Bikaner');
insert into patients values (2,'Raj',22,'Male','6377669255','Churu');
insert into patients values (3,'Rakhi',17,'Female','1234567897','Jaipur');
insert into patients values (4, 'Prem',21,'Male','5641554818','Bikaner');
insert into patients values (5, 'Abhi',35,'Male','647937085','Delhi');
select * from patients;
select * from patients where Age > 22;
select * from patients where Age between 17 and 25;
select * from patients where Name like 'R%';
select * from patients where Age = 20 or Addresh = 'Jaipur';
select * from patients where Gender = 'Female' and Name = 'Rakhi';
select * from patients where not Addresh = 'Jaipur';
show tables;
