-- 🔑 1. Primary Key
-- Definition: Primary Key ek unique identifier hota hai jo table ke har record ko uniquely identify karta hai.
-- Ek table me sirf ek primary key hoti hai, aur isme duplicate values ya NULL allowed nahi hota.
-- Ye ek ya multiple columns ka combination bhi ho sakta hai (Composite Primary Key).

-- 🔑 2. Foreign Key
-- Definition: Foreign Key ek column (ya columns) hota hai jo dusre table ke Primary Key ko reference karta hai.
-- Ye relationship banata hai tables ke beech (Parent-Child relationship).
-- NULL allowed hai, lekin value agar di gayi to wo referenced table me exist karni chahiye.
-- example -> 
-- CREATE TABLE Orders (
--     OrderID INT PRIMARY KEY,
--     RollNo INT,
--     FOREIGN KEY (RollNo) REFERENCES Student(RollNo)
-- );
-- Yaha RollNo ek Foreign Key hai jo Student table ke RollNo ko reference karta hai.


-- 🔑 3. Candidate Key
-- Definition: Candidate Key ek aise column (ya column ka set) hote hain jo table ke har row ko uniquely identify kar sakte hain.
-- Ek table me multiple Candidate Keys ho sakte hain.
-- Inme se ek ko Primary Key banaya jata hai, aur baaki alternate key kehlate hain.
-- example -> 
-- CREATE TABLE Student (
--     RollNo INT,
--     AadharNo VARCHAR(12),
--     Email VARCHAR(50),
--     PRIMARY KEY (RollNo)
-- );
-- Yaha RollNo, AadharNo, aur Email teeno Candidate Keys hain.
-- Lekin humne RollNo ko Primary Key banaya.
-- Baaki (AadharNo, Email) alternate keys hain.


-- 🔑 4. Super Key
-- Definition: Super Key ek set of attributes (columns) hota hai jo har row ko uniquely identify karta hai.
-- Har Candidate Key ek Super Key hoti hai, lekin har Super Key Candidate Key nahi hoti.
-- Super Key me extra unnecessary columns bhi ho sakte hain.
-- 👉 Example:
-- {RollNo}, {AadharNo}, {Email}, {RollNo, Name}, {AadharNo, Age} sab Super Keys hain.
-- Lekin minimum unique identifiers hi Candidate Keys hote hain.


-- 🔑 5. Unique Key
-- Definition: Unique Key bhi Primary Key ki tarah hota hai, lekin difference ye hai:
-- Ek table me multiple Unique Keys ho sakte hain.
-- Unique Key me NULL values allowed hoti hain (lekin ek se zyada NULL allowed nahi hota).
-- example -> 
-- CREATE TABLE Employee (
--     EmpID INT PRIMARY KEY,
--     Email VARCHAR(50) UNIQUE,
--     PhoneNo VARCHAR(15) UNIQUE
-- );
-- Yaha Email aur PhoneNo dono Unique Keys hain.


use sakila;
show tables;

select * from address;

select count(address_id), count(address2), count(*) from address;  -- count() NULL value ko count nhi krta h

-- drop table product;
-- drop table orders1;

create table product( id int, pname varchar(20), amount int);
insert into product values(10,"Iphone",20000), (11,"TV",10000),
(12,"LED",3000), (13,"Jeans",800);
select * from product;
  
create table orders1( oid int, location varchar(20), productid int);
insert into orders1 values(124111,"Jaipur",10), (124112,"GOA",11),
(145631,"Manali",12), (59869011,"Raipur",16);
select * from orders1;

-- join syntex --> select col, col2... from table join table2  condition;

-- inner join == join ( both are correct ways )
-- with the help of 'where' keyword
select prod.id, prod.pname, prod.amount, ord.productid, ord.oid, ord.location from product as prod 
join orders1 as ord where prod.id = ord.productid;

select o.oid, o.location, p.pname from orders1 as o 
join product as p where o.productid = p.id;

-- with the help of 'on' keyword
select o.oid, o.location, p.pname from orders1 as o 
inner join product as p on o.productid = p.id;


-- left outer join --> left ka complete data or matching or right table

select o.oid, o.location, o.productid, p.pname from orders1 as o 
left join product as p on o.productid = p.id;

-- right outer join --> right ka complete data or matching or left table

select o.oid, o.location, o.productid, p.pname from product as p
right join orders1 as o on o.productid = p.id;


use sakila;
select * from actor;
select * from film_actor;

desc film_actor;

select fa.actor_id, fa.film_id, a.first_name from actor as a
left join film_actor as fa on a.actor_id = fa.actor_id;

select fa.actor_id, fa.film_id, a.first_name from actor as a
right join film_actor as fa on a.actor_id = fa.actor_id;


use sakila;

-- film table has film_id as primery_key
select * from film_actor;
select * from film;
select count(film_id) as total_id, count(distinct film_id) as total_unique_id from film_actor;

desc film;
desc film_actor;

select f.film_id, f.title, f.release_year, fa.actor_id from film as f
join film_actor as fa where f.film_id = fa.film_id;


drop table students1;

CREATE TABLE Departments1 (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- Create Students table
CREATE TABLE Students1 (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments1(DepartmentID)
);


INSERT INTO Departments1 (DepartmentID, DepartmentName)
VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics'),
    (3, 'Physics');
   
INSERT INTO Students1 (StudentID, StudentName, Age, DepartmentID)
VALUES
    (101, 'Alice', 20, 1),
    (102, 'Bob', 21, 2),
    (103, 'Charlie', 22, 1),
    (104, 'Diana', 23, 3),
    (105, 'Evan', 20, NULL); -- Evan has no department assigned
   
select * from Students1;
select * from Departments1;

select s.studentid, s.studentname,  d.departmentname
from students1 as s join departments1 as d
  where s.departmentid = d.departmentid;


-- self join ---> A Self Join is a regular join where a table is joined with itself.
-- We give the same table two different aliases and then compare rows within the same table.

drop table employee81;

create table employee81(eid int, ename varchar(20), managerid int);
insert into employee81 values(10, 'yesh', null), (11, 'aman', 12), (12, 'naina', 10),
(13, 'happy', 11);

select * from employee81;   -- in this eid will be primery_key and managerid will be foregin_key (ye eid or managerid ka relation btaega)

select e.eid, e.ename, e.managerid, mgr.ename from employee81 as e 
join employee81 as mgr where e.managerid = mgr.eid;     -- isme manager(mgr) ka reference change kr skte h as employee81(mgr). 


CREATE TABLE Courses1 (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    PrerequisiteCourseID INT,
    FOREIGN KEY (PrerequisiteCourseID) REFERENCES Courses1(CourseID)
);

INSERT INTO Courses1 (CourseID, CourseName, PrerequisiteCourseID)
VALUES
    (1, 'Intro to Programming', NULL),
    (2, 'Data Structures', 1),
    (3, 'Algorithms', 2),
    (4, 'Databases', 1),
    (5, 'Advanced Databases', 4),
    (6, 'Computer Networks', NULL),
    (7, 'Operating Systems', 2),
    (8, 'Computer Architecture', 1),
    (9, 'Machine Learning', 3),
    (10, 'Artificial Intelligence', 3),
    (11, 'Deep Learning', 9),
    (12, 'Compiler Design', 7),
    (13, 'Cloud Computing', 6),
    (14, 'Cybersecurity Fundamentals', 6),
    (15, 'Blockchain Technology', 14);

select * from courses1;

select c.courseid, c.coursename, c.prerequisitecourseid, cr.coursename from courses1 as c
join courses1 as cr where c.prerequisitecourseid = cr.courseid;

-- this is also self join bcs that we want complete data so we are use left join keyword and replace where keyword -> on
select c.courseid, c.coursename, c.prerequisitecourseid, cr.coursename from courses1 as c
left join courses1 as cr on c.prerequisitecourseid = cr.courseid;


use sakila;
select * from actor;
select * from film_actor;

select a.actor_id, a.first_name from actor as a
join film_actor as fa where a.actor_id = fa.actor_id;

-- natural join 

select * from product;
select * from orders1;
alter table orders1 rename column productid to id ;

select * from orders1;

-- natural join is a kind of join in which no any common column that is natural join ya cartision join

-- left table hm vo rkhte h jo memory m load ho ske...bcz right table se row-by-row check kiya jata h

-- inner join
-- table join table2 where clause
-- table join table2 on 
-- cartision join m * n => 10 * 2 => 20


-- these are same 
select a.actor_id, a.first_name from actor as a
join film_actor as fa where a.actor_id = fa.actor_id;

select a.actor_id, a.first_name from actor as a
inner join film_actor as fa where a.actor_id = fa.actor_id;

select a.actor_id, a.first_name from actor as a
inner join film_actor as fa using (actor_id);


select a.first_name, count(fa.film_id) from actor as a
join film_actor as fa where a.actor_id = fa.actor_id
group by a.first_name;

select * from actor;
select * from film_actor;
select * from film;

-- both same ...
select act.actor_id, act.first_name, fa.film_id, f.title from actor as act
join film_actor as fa on act.actor_id = fa.actor_id
join film as f on fa.film_id = f.film_id;

select act.actor_id, act.first_name, fa.film_id, f.title from actor as act
join film_actor as fa on act.actor_id = fa.actor_id
join film as f where act.actor_id = fa.actor_id and fa.film_id = f.film_id;



use world;
show tables;

select * from city;
select * from country;

-- Assignment--->

-- get the city name and the district where the district do not have the world noord.
select name, district from city where district not like '%Noord%';

-- get the total number of cities present in each country having the population greter than 1.5 lakhs
-- solution-1
select countrycode, count(name) from city where population > 150000 group by countrycode;

-- solution-2
select ct.name as country_name, COUNT(c.ID) as total_cities
from country as ct
join city as c on c.CountryCode = ct.code
where c.Population > 150000
group by ct.name;

-- get the district name which has more then two cities.
select c.district, count(c.id) as total_cities from city as c
group by c.district having count(c.id) > 2;

select * from city;
select * from country;

-- find the city name the countrycode and the counrty name where the country population is greter then 50000
select c.name, c.countrycode, ct.name from city as c
join country as ct on c.countrycode = ct.code
 where c.population > 50000;

-- get the district and the total population for each country
select c.district, ct.name as country_name, sum(c.population) as total_population from city as c
join country as ct on c.countrycode = ct.code
group by c.district, ct.name;

-- get the total number of countries present in each continent having there independence after 1920
select ct.continent, count(ct.code) from country as ct where ct.indepyear like 1919
group by ct.continent;

-- get the avg surface area the total population avg life expectency and the total number of continents available for each region. 
select ct.region,
 avg(ct.surfacearea) as AvgSurfaceArea, 
 sum(population) as TotalPopulation,
 avg(lifeexpectancy) as AvgLifeExpectancy 
 from country as ct
group by ct.region; 

