use sakila;
select * from actor;

select * from actor where first_name like '%E%';

-- length  function give size in bytes
-- char_length function  gives size in number of character
select length('女'), char_length('女');

-- concat_ws  --> concat with seperater
select first_name,substr(first_name,3),
last_name, concat('Mr', first_name, ' ', last_name),
concat_ws(' ', 'Mr', first_name, last_name) from actor;

select first_name, substr(first_name, 2, 3) from actor;

-- locate() --> to get location of character (konsi position se dhudhna h)
select first_name, locate('E', first_name, 5), replace(first_name, 'E', '_')
from actor;

select char_length(      trim(' hey ')   );
 
-- aggregate function --> are function that perform calculation over the rows, 
	-- like min(), max(), sum(), avg(), count() etc.
 
-- scaler function --> apply on 1 row ---> return 1 row
-- multi row functions category --> apply on multiple rows and return 1 or more rows as output
 
 use sakila;
 
 select * from payment;
 select count(amount), sum(amount), avg(amount) from payment;
 
 
 select count(amount), sum(amount), avg(amount) from payment where customer_id = 1;
 
 select count(amount), sum(amount), avg(amount) from payment where customer_id = 2;
 
 -- for readable
 select count(amount) as totalTransation,
 sum(amount), avg(amount) as AvgAmount from payment
 where customer_id = 2;
 
 -- group by ---> collection of similar values
 select customer_id, count(amount), sum(amount), 
 max(amount), min(amount) from payment group by customer_id;
 
 -- get the total number of customer serve by staff id=1
 select count(distinct customer_id) as total_customers from payment where staff_id = 1;
 
 -- get the total amount and the avg amount spent by customer id=5
 select sum(amount) as total_amount, avg(amount) as avg_amount from payment where customer_id = 5;
 
 -- get the total amount spent and the max amount spent in the month of may
 select sum(amount) as total_amount_may, max(amount) as max_amount_may 
 from payment where extract(month from payment_date) = 5;
 
 -- get the  number of transection and the avg transection amount done for each month
select extract(month from payment_date) as month_number,
count(*) as total_transactions, avg(amount) as avg_transaction_amount
from payment
group by extract(month from payment_date)
order by month_number;
 
 -- round ---> round off number, 
 select 10.5, round(10.4), round(10.34,1), round(42.58,-1), round(46.58,-1);
 select round(46.58,-2), round(73.58,-2);
 
 -- Truncate ---> just use to extract the values ,
 select truncate(76.58, 1), round(76.35, 1);
 
 -- mod, pow --> these are numeric functions
 select mod(13,3), pow(2,3);
 
 -- floor ---> neeche convet krta h
 -- ceil -->> uper convert krta h
 select floor(5.99999), ceil(2.001);
 
 -- data function ---> extract the data from the date
 
 select curtime(), curdate(), current_date(), current_timestamp(),now();
 
 -- adddate --> syntex --> (col, no. of days)
 select now(), adddate( now(), 20);
 
 select now(), adddate( now(), 20), adddate( now(), interval 2 hour);
 
 select now(), month( now());
 select now(), year(now());
 select now(), weekofyear(now());
 
 select now(), adddate(now(), 20), adddate(now(), interval -2 hour);  -- it shows 2 hrs back 
 
 -- mostly use --> adddate, year, now, curdate, month, extract, date_format, datediff
 
 -- date_format ---> extract the data from date and represent it in string format
 select now(), date_format( now(), 'Year is %Y Month is %M');   -- detail m show krega --> year 2025, month august
 select now(), date_format( now(), 'Year is %y Month is %m');   -- sort m show krega ---> year 25, month 5
 
 -- group by 
 -- jiss column pr group by kiya , vhi column select kr skte h
 
 select amount, count(amount) from payment group by amount;
 
 select count(amount) as no_of_customer,
 sum(amount) as total_amount from payment group by staff_id;
 
 -- hrr customer ne kitna payment kiya 
 select customer_id, sum(amount) from payment group by customer_id;
 
 -- can we use where condition with group by --so yes we can
 select customer_id, sum(amount) from payment where customer_id > 3 group by customer_id;
 
 -- it will gives an error --- bcz that where ko agg function ke sath nhi chl skti-- or where ka use tb he kr skte ho jb table ke under data ho
 select customer_id, sum(amount) from payment where sum(amount) > 100 group by customer_id;


 select customer_id, sum(amount) from payment group by customer_id having sum(amount) > 100;
 
 -- i need to get that perticular customer and the amount spent in the month june where the total payment exceed 50;
 
select customer_id, sum(amount) from payment
where extract(month from payment_date) = 6 group by customer_id having sum(amount) > 50;


-- multi group by -->
select * from payment;

select customer_id, count(amount) from payment group by customer_id;

-- hrr ek customer ke hrr amount kr count nikalna h
select customer_id, amount, count(amount) from payment  group by customer_id, amount;

-- hrr customer ne hrr mahine kitna amount spent kiya 

select customer_id, extract(month from payment_date) as month_number,
sum(amount) as total_amount_spent
from payment group by customer_id, extract(month from payment_date)
order by customer_id, month_number;

-- get the avg amount spended in each month by the staff
select staff_id, extract(month from payment_date) as month_number,
avg(amount) as avg_amount_spent
from payment group by staff_id, extract(month from payment_date)
order by month_number, staff_id;


-- Assignment
	-- diff. b/w where and having clause
	-- distinct vs group by
	-- what is sql and type of sql language

