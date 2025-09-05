-- order by, alias, multi-row functions

-- order by.....ascending order m data ko arrenge krna
-- desc... descending order m arrenge krna 

use sakila;
select * from actor order by first_name, actor_id;
select * from actor order by first_name, actor_id desc;

select actor_id, actor_id + 10 from actor;

-- alias...use for nick name 
select actor_id, actor_id + 10 as 'newactor' from actor;


-- aggregate function....agg function are those function which is use to 
						-- perform calculation over the certain values

-- multi-row....multi row ke liye apply hoga or ek single output dega
-- like sum, count, max, min, avg

select * from payment;

-- distinct()...in the string funtion that remove the duplicate values
select distinct(customer_id) from payment;

-- count()...count the values...aapke pas kitne custome aaye
-- or unique customer chahiye to count(distinct()) ka use krte h

select count(customer_id) from payment;
select count(customer_id), count(distinct(customer_id)) from payment;

-- mere pas kitne repetative customers aaye
select count(customer_id)as totalCustomer,
 count(distinct(customer_id)) as uniqueCustomer,
count(customer_id) - count(distinct(customer_id)) as repetativeCustomer from payment;

-- total payment kitne huye, max payment kitna hua, 
select count(amount), sum(amount), avg(amount), max(amount), min(amount)  from payment;

-- ## kisi agg function ke sath kisi normal column ko select nhi kr skta 
select sum(amount), amount from payment;


