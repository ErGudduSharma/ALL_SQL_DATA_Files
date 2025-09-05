select database();

use sakila;

select actor_id, actor_id*10, last_name from actor;

select actor_id, actor_ID*10, last_name from actor;

## SQL case sensitive nhi hota h.....isme small ya capital m likh skte h
## SQL ko multiple lines m bhi likh skte h

## where ---> where ka use condition ke liye hota h, jo ki table ke bad hota h

select * from actor where actor_id=2;

# character or string ke liye only single quots(' ') ka use krte h for best practice.
select * from actor where first_name='ED';

## Operators....
# Comperision Operators...alter

use sakila;
select * from actor;

select * from actor where actor_id = 2;

select * from actor where actor_id != 2;

select * from actor where actor_id <> 2;

### between operator (get the data within a range)...
select * from actor where actor_id between 2 and 5;
select * from actor where actor_id not between 3 and 5;

### in operator (it is used to define the data)
select * from actor where actor_id in (2,5);
select * from actor where actor_id not in (2,5);

-- isme se mujhe id = 20 chahiye but use of not in...
select * from actor where actor_id not in (select actor_id from actor where actor_id !=20);
select * from  actor where actor_id = 20 and actor_id not in (select actor_id from actor where actor_id !=20);
select * from  actor where actor_id = 20;


-- SELECT first_name, actor_id FROM actor WHERE 20 IN (SELECT actor_id FROM actor);


### like operator (this is used to compaire values but based on the pattern)
select * from actor where first_name = 'ED';
select * from actor where first_name like 'ED';

## isnull ....like- Find employees who didn't receive a bonus
select * from actor where first_name is null;
select * from actor where second_name is not null;

## but this not real case senario of using like operator, like operator is used to get the data based on the patten
## and for finding out these pattern it use some wildacard character ( which have special meaning or special working and can say special way of execution)

## in wildcard character, are included(like underscore( _ ), % etc)

-- ED, EDE, Ellen, %
select * from actor where first_name like 'T%';
select * from actor where first_name like '%A%';

-- if want to get second character ...
select * from actor where first_name like '_D';

select * from actor where first_name like '_D%';

select * from actor where first_name like '%';    # this is mostly used for complete data 

## Operator are use for a pattern that process between the two operands
select * from actor where first_name='ED' and actor_id > 100;

select * from actor where first_name='ED' or actor_id > 100;

select * from actor where actor_id > 10 and actor_id < 25;

# between operator is define for range of values....
select * from actor where actor_id between 11 and 24;  

select * from actor where actor_id between 2 and 5;

## in operator are use for specific values....
select * from actor where actor_id in (2,5,7);

## Like Operator ... ye ek pattern pr kam krta h
## jese ki...

# both the statement is same ...
select * from actor where first_name = "NICK";
select * from actor where first_name like "E";

## in like operator... % [ zero or more character]
## .....     _ (underscore) that have only 1 character

select * from actor where first_name like "N%";   # this is use to find first character of all data
select * from actor where first_name like "%T";   # this is use to find last character

## mujhe esa data chhiye jiska first char. or last char. get krna ho
select * from actor where first_name like "S%T";

## mujhe esa data chahiye jisme first char. to E ho or second char. kuch bhi ho then

select * from actor where first_name like "E_";
select * from actor where first_name like "_A_";
select * from actor where first_name like "_A%";   # use of % ...isme A ke bad kitne bhi character ho


## PRACTICE QUESTIONS....

## i need to get all from actor table where id is 3 or 5, 7
select * from actor where actor_id in (3, 5, 7);

## i need to get those details where actor id is either from 7 to 3 
select * from actor where actor_id between 3 and 7;

## i need to get those first name where actor id doesn't belong to 3 to 100
select * from actor where actor_id not between 3 and 100;

## get the first name of the those user second char. is E or last char. is R hoga
select * from actor where first_name like "_E%R";

## get the first name where NN can bhi present any where
select * from actor where first_name like "%NN%";

## get the first and last name where the minimum char. is 2 and last char should be S in last name column
# select * from actor where length(first_name) <= 2 and last_name like "%S";
select * from actor where last_name like '%S__';

## get the first name where name should be of 5 char.
# select * from actor where length(first_name) = 5;
select * from actor where first_name like '_____';

## second char. A, last third is H , and at the center would be T at any place
select * from actor where first_name like '_A%T%H__';


## use of (not between, not in, not like)...mtlb iske alava koi bhi
select * from actor where first_name not like '%A%';

## distinct (column me se unique value nikalta h), count (count the no. of rows)

select distinct(first_name) from actor;
select count(first_name) from acotr;

select count(distinct(first_name)) from actor; ## counts the total number of unique values



