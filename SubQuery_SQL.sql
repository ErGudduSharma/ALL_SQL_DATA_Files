-- sub-query...... A sub-query is a query written inside another query, usually inside the WHERE, FROM, or SELECT clause,
-- to help the main query get the required result.

select * from customer;

select distinct store_id from customer where store_id = 1;

-- the ways of create sub-querys...
-- select outer_col from (select innercol or all(*) from tbn where colname condition value) as namefortable;
-- 1. use with... where


-- nested type query....single row sub query
select * from customer where store_id = (select distinct store_id from customer where store_id = 1);

select * from film;

-- mujhe sare film find krne h jiske pass highest rental rate ho
select title, rental_rate from film where rental_rate = (select max(rental_rate) from film);

-- payment amount disply krna h
select * from payment;
select avg(amount) from payment;

select * from payment where amount > (select avg(amount) from payment);

-- find the film whose length is equal to minimum film length
select * from film where length(title) = (select min(length(title)) from film);

-- find the customer who has made the maximum total payment..
select * from customer where customer_id = (select customer_id from payment
group by customer_id order by sum(amount) desc limit 1);
 

-- 2. use with... from 
select * from (select * from payment where amount > 10 ) as t1;

--  <<------ Questions Practice ----->>>

-- you have to find the highest salery from employee table using subquery
use sakila;

select * from employees;
select * from employees where employee_id > (select max(salary) from employees);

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







