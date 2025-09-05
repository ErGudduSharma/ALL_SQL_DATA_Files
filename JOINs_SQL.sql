-- Joins -- In SQL, a JOIN is used to combine rows from
-- two or more tables based on a related column between them.
 
 -- join.....extract the data based on the condition
 
 use sakila;
create table t1(id int); 
insert into t1(id) values(1),(2),(3),(4),(5);

create table t2(id int); 
insert into t2(id) values(1),(2),(1),(3),(4);

insert into t1(id) values(null);
insert into t1(id) values(null);
insert into t2(id) values(null);

select * from t1; 
select * from t2;

-- inner join -----> INNER JOIN returns only the matching rows from both tables based on a common column.

-- select col1, col2 from left table
-- inner join right_table on left_table.columns = righttable.columns

select * from t1 a       -- like replace the name of t1 = a or t2 = b
inner join t2 b on a.id = b.id;

--  ydi single column m Null value h to ,Null value se result generate nhi hoga

use sakila;

select * from customer;
select * from payment;
select * from address;

-- for two table...
select c.first_name, p.amount from customer c 
inner join payment p on c.customer_id = p.customer_id;

-- for three table...
select c.first_name, p.amount, a.address from customer c
inner join payment p on c.customer_id = p.customer_id
inner join address a on c.address_id = a.address_id;


-- Practice Questions

# 1. List all films along with their language names.
use sakila ; 
select * from film ; 
select * from language ; 

select f.title, l.name from film as f
inner join language as l on f.language_id = l.language_id;

-- 2. Get all staff members along with their store names.
select * from staff ; 
select * from store ; 

select staff.first_name, staff.last_name, store.store_id, store.address_id from staff 
inner join store on store.store_id = staff.store_id;

-- 3. Display all inventory items along with their film titles.
select * from inventory ; 
select * from film ; 

select i.inventory_id, f.title from inventory as i
inner join film as f on i.film_id = f.film_id;


-- 4. list all addresses along with their city names. 
select * from address ; 
select * from city ;




select address.address, city.city from address
inner join city on address.city_id = city.city_id ; 

-- 5. List all films along with their actors and language.
select * from film ; 
select * from film_actor  ; 
select * from language ;  
 select * from actor ; 
 
select film.title , actor.first_name , actor.last_name , language.name from film 
inner join film_actor on film.film_id  = film_actor.film_id
inner join actor on  actor.actor_id = film_actor.actor_id 
inner join language on language.language_id = film.language_id ; 

--  6. Display staff details along with store address, city, and country.
select * from store  ;  
select * from staff ; 
select * from address ; 
select * from city ; 
select * from country ; 

select staff.first_name , staff.last_name , store.store_id , address.address , city.city , country.country from staff
inner join store on staff.store_id = store.store_id
inner join  address on store.address_id = address.address_id
inner join  city on address.city_id = city.city_id
inner join  country on city.country_id = country.country_id;



-- Null or not Null ----
select * from t1;
select * from t1 where id is null; -- it will display null values only
select * from t2 where id is not null;   -- it will display other then null values

select * from t2 where id is null;
select count(*) from t2 where id is null;    -- count the how many null values is there 

-- left outer join-----> 
		-- LEFT OUTER JOIN (or LEFT JOIN) returns:
			-- All rows from the left table
			-- Matching rows from the right table
            

select * from t2;
select * from t1
left join t2 on t1.id = t2.id;

delete from t2 where id = null;

select * from t1
left join t2 on t1.id = t2.id;

-- right join -----> 
	-- RIGHT JOIN returns:
		-- All rows from the right table
		-- Matching rows from the left table
		-- If no match → left table columns will be NULL

select * from t1
right join t2 on t1.id = t2.id;


use sakila;
select * from customer;
select * from payment;
select * from rental;

-- show customer name , rental id and payment amount 
select c.first_name, r.rental_id, p.amount from customer c
left join rental r on c.customer_id = r.customer_id
left join payment p on r.rental_id = p.rental_id;


-- Learning Assignments

-- List all customers with rental and payment details, including customers with no rentals.
select 
c.customer_id, c.first_name, r.rental_id, p.payment_id, p.amount
as payment_amount from customer c
left join rental r on c.customer_id = r.customer_id
left join payment p on r.rental_id = p.rental_id;

-- Find all films, then join them with inventory items and their rental details. 
-- Display films even if they have no inventory or rentals.
select f.film_id, f.title, i.inventory_id, r.rental_id, r.rental_date, r.return_date
from film f
left join inventory i on f.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id;

-- Display customers, their rental count, and total payment amount.
select 
c.customer_id, c.first_name, c.last_name,
COUNT(r.rental_id) as total_rentals,
SUM(p.amount) as total_payment
from customer c
left join rental r on c.customer_id = r.customer_id
left join payment p on c.customer_id = p.customer_id
group by c.customer_id, c.first_name, c.last_name;


-- List all staff members with their payment amounts. Display all payments even if the staff record is missing.
select 
p.payment_id, s.first_name, s.last_name,
p.amount as payment_amount,
p.payment_date, s.staff_id
from payment p
left join staff s on p.staff_id = s.staff_id;


-- using Union----in this duplicate value are not allowed

select * from t1;
select * from t2;

select * from t1 union
select * from t2;

-- using Union all ---- it is use when unique values are importent

SELECT * FROM t1
UNION ALL
SELECT * FROM t2;

-- for full outer join ---- in MySQL it don't support FULL JOIN directly so we are use 

			-- left join + union + right join

use sakila;
select * from students;

SELECT t1.id FROM t1
LEFT JOIN t2 ON t1.id = t2.id
UNION ALL 
SELECT t2.id FROM t1
RIGHT JOIN t2 ON t1.id = t2.id;

show tables;










-- get the actor_id and the number of movis he has done in his whole cereer.
select * from actor;
select * from film_actor;

-- first solution.....
select fa.actor_id, count(fa.film_id) as total_movies
from film_actor as fa 
group by fa.actor_id
order by total_movies desc;

-- second solution.....
select a.actor_id, a.first_name as actor_name, count(fa.film_id) as total_movies
from actor as a
inner join film_actor as fa on a.actor_id = fa.actor_id
group by a.actor_id, a.first_name
order by total_movies;


-- get the title and the film_id for the movies who has rating of the nc-17 and sort all the movie based on descending order of film_id
select film_id, title, rating from film where rating like 'NC-17' order by film_id desc;

-- You have to find the second highest salary from employee table using subquerry.
select * from employees;
select max(salary) from employees where salary < (select max(salary) from employees);

-- list the title of all films and the names of the actors who acted in them
select * from film;
select * from actor;
select * from film_actor;

select f.title, concat(a.first_name, ' ', a.last_name) as fullname from film as f
inner join film_actor as fa on f.film_id = fa.film_id
inner join actor as a on fa.actor_id = a.actor_id;

-- find the name of the customers and the titles of the films they rented
select * from customer;
select * from film;
select * from rental;
select * from inventory;

select c.first_name, f.title, r.rental_id from customer as c
inner join rental r on c.customer_id = r.customer_id
inner join inventory i on r.inventory_id = i.inventory_id
inner join film f on i.film_id = f.film_id;

-- Show the names of stores and the cities they are located in.
select * from city;
select * from store;
select * from address;

select s.store_id, c.city from store as s
inner join address as a on s.address_id = a.address_id
inner join city as c on a.city_id = c.city_id; 

-- Find the names of staff members and the stores they work at.
select * from staff;
select * from store;

select concat(sf.first_name,' ', sf.last_name) as staff_name,
c.city as store_city from staff as sf
inner join store as s on sf.store_id = s.store_id
inner join address as a on s.address_id = s.address_id
inner join city as c on a.city_id = c.city_id;


-- List all customers along with the total number of rentals they have made.
select * from customer;
select * from rental;

select concat(c.first_name, ' ' , c.last_name) as customer_name, count(r.rental_id) as total_no_rent
from rental as r
inner join customer as c on c.customer_id = r.customer_id
group by c.customer_id
order by total_no_rent;


create table sales (
    sale_id int primary key auto_increment,
    region varchar(50),
    product varchar(50),
    quantity int,
    sale_date date
);

insert into sales (region, product, quantity, sale_date) values
('North', 'Laptop', 10, '2025-01-05'),
('North', 'Mouse', 5, '2025-01-07'),
('South', 'Keyboard', 8, '2025-01-08'),
('East', 'Monitor', 12, '2025-01-09'),
('West', 'Laptop', 15, '2025-01-10'),
('East', 'Mouse', 7, '2025-01-12'),
('South', 'Monitor', 9, '2025-01-14'),
('West', 'Keyboard', 5, '2025-01-15'),
('North', 'Monitor', 14, '2025-01-17'),
('South', 'Laptop', 20, '2025-01-18');


select * from sales;
select region, sum(quantity) as total_quantity
from sales group by region order by total_quantity desc;

select region, sum(quantity) as total_quantity
from sales group by region
having 
sum(quantity) = (select max(sum_qty) from (select sum(quantity) as sum_qty
            from sales group by region) as t);

-- find the second highest....
select region, total_quantity from
 (select region, sum(quantity) as total_quantity
    from sales group by region) as t
having 
    total_quantity = (select max(total_qty)
	from (select sum(quantity) as total_qty
	from sales group by region
having 
	sum(quantity) < (select max(total_quantity)
	from (select sum(quantity) as total_quantity
	from sales group by region) as x)) as y);


