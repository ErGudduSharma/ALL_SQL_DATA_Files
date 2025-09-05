-- String function, date-time, case function --

-- Function --
-- code reusable
-- string functions
-- scaler functions...multi-row functions

-- ese function jo hr ek row ke upr apply hoga ...hr line ke liye result dega

use sakila;
select * from actor; 

-- AGGREGATE FUNCTIONS --
select max(amount) as max_amount from payment;
select min(amount) as max_amount from payment;
select sum(amount) as max_amount from payment;
select avg(amount) as max_amount from payment;
select power(2,3) as power;
select count(*) as total_records from customer;
select abs(-90) as positive;

select max(address_id) as max_value from customer;
select max(address_id) as address_val from customer where customer_id between 1 and 10;
select sum(address_id) as address_val from customer where customer_id between 1 and 10;

select avg(address_id) as address_val from customer where active = 0;

-- LIMIT -- starting ke kitne recode show krna h
select * from customer limit 5;

-- OFFSET -- starting ke kitne record ko hide krna h 
select * from customer limit 3 offset 5;

-- STRING FUNCTION --

-- concat()....concatinate the data...add the data
select 'python', 'programming', concat('python', 'programming') as name;
select concat(first_name,' ', last_name) as full_name from customer;

select first_name, last_name, actor_id, 
concat(first_name,' ', last_name, actor_id) from actor;

-- lower() ...is use to convert upper case to lower case
select lower(first_name) as name from customer;
select first_name, lower(first_name) from actor;

-- uppercase --
select upper(first_name) as name from customer;

-- using concat_ws()... seperate the data using ('$', ' ', '_', etc)
select first_name, last_name, actor_id, 
concat_ws('_',first_name, last_name, actor_id) from actor;


-- length()...this is return length of the data in byte
select first_name, length(first_name) from actor;

-- dummy table (1 row 1 column)
select 1+2 from dual;
select length('hey') from dual;
select length('π') from dual;

-- char_length() ... it gives in term of count of data
select char_length('π3') from dual;

-- for nested function 
select first_name, lower(first_name), upper(lower(first_name)) from actor;

-- length function.....that count...total character kitne h
select first_name, lower(first_name), upper(lower(first_name)), length(first_name) from actor;


-- for substring -- use for string slicing 
select substr('programming', 1,5) as filter;

-- left --  left most character
select left('python',3) as filter;

-- right -- right most character
select right('python',5) as filter;

select * from customer;
select * from customer where first_name like "A__";
select right(first_name,2) from customer where first_name like '%__A__%' ;

-- locate -- use to find the location of the word
select locate('A',first_name), first_name from customer;

select first_name, substr(first_name, locate('A', first_name) + 1, 3) as filter from customer;

-- substr function -- it reaturn substring as specified...(col, index, total_character)
-- substr(first_name, -5, 2).... -5 se leke last 2 charcter tk
select first_name, substr(first_name, 3), substr(first_name, 2, 4) from actor;

select first_name, substr(first_name, 3), substr(first_name, 2, 4), substr(first_name, -5) from actor;


-- instr()....return ths index of the first occurence of substring.....
select first_name, instr(first_name, 'E') from actor;


-- assignment -1  (23-07-25)
-- find the customer with second highest address_id
select max(address_id) as max_val from customer;

-- find the top 3 customer on basis of address_id is greater.
SELECT * FROM customer ORDER BY address_id DESC LIMIT 3;


## distinct (column me se unique value nikalta h), count (count the no. of rows)

select distinct(first_name) from actor;
select count(first_name) from acotr;

select count(distinct(first_name)) from actor; ## counts the total number of unique values


-- trim -- it is use to remove white space 
select first_name, '         hey     ' from actor;
select first_name, trim('       hey      ') from actor;


-- numbers, date --

-- dual table -- ..... ye ek table hoti h jo ki SQL ne hme ek row or ek column dekhne ke liye de rkha h
-- row, column me output deta h

select 9*15543 from dual;

-- now() -- isse current data, current time, system date return krta handler
select sysdate(), curdate(), curtime(), current_timestamp(), now() from dual;

select now(), adddate(now(), 2) from dual; -- adddate()....date m 2 din add krna 

-- month m 2 month add krna h
select now(), adddate(now(), interval 2 month) from dual;
select now(), adddate(now(), interval 2 week) from dual;
select now(), adddate(now(), interval 3 minute) from dual;

-- difference b/w two dates
select datediff('2025-05-30 17:16:58', '2025-07-30 17:16:58') from dual;   -- 2 dates m difference

select last_day(now() ) from dual;   -- month ki last date kya hogi 
select month(now()), year(now()) from dual;  -- konsa moth chl rha h


-- extract -- values exract krna... 
select extract(year from now()) from dual;
select extract(minute from now()) from dual;










