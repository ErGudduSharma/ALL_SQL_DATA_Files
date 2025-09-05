-- Joins -- In SQL, a JOIN is used to combine rows from
	-- two or more tables based on a related column between them.
 
 -- join.....extract the data based on the condition
 
use regex;
create table product( pid int, pname varchar(20), price int);
insert into product values(10,"Iphone",20000), (11,"TV",10000),
(12,"LED",3000), (13,"Jeans",800);

select * from product;

create table orders1( oid int, city varchar(20), pid int);
insert into orders1 values(124111,"Jaipur",10), (124112,"GOA",11),
(145631,"Manali",12), (59869011,"Raipur",16);
select * from orders1;


-- jb m koi condition nhi deta hu to uss case m cross ya cartesion join bnta h
select o.oid, o.city, o.pid, p.pname from orders1 as o
join product as p;

-- Cross join / Cartesion join... formula is (m*n)----
-- it is type of join where each row of first table and  is being connected to 
-- each row of second

-- COMMON Condition
select o.oid, o.city, o.pid, p.pname from orders1 as o
join product as p where o.pid = p.pid;

-- inner join -----> INNER JOIN returns only the matching rows from both tables based on a common column.
-- ( inner join is a kind of join where will be collecting the data from two table 
	-- based on common values)
    
-- select col1, col2 from left table
-- inner join right_table on left_table.columns = right_table.columns

-- New Syntex
select o.oid, o.city, o.pid, p.pname from orders1 as o
inner join product as p on o.pid = p.pid;

-- inner join ke case m where or on dono he use kr skte h.

-- jiss table ka data mostly required h to uske liye outer join ka use krte handler

-- left or right join ke case m where ka use nhi kr skte h.. on ka he use hoga 

-- left join ke case m left table wala complete data to milega he 
 
select o.oid, o.city, o.pid, p.pname, p.pid from product as p
left join orders1 as o on o.pid = p.pid;

-- or right join ke case m right table ka complete data to milega he milega 
select o.oid, o.city, o.pid, p.pname, p.pid from product as p
right join orders1 as o on o.pid = p.pid;


use sakila;
select * from actor;
select * from film_actor;
select * from film;

-- you have to combine film_actor and film table to find out tha actor_id, film_id and movie name done by each actor
select a.actor_id, fa.film_id, a.first_name, a.last_name from actor as a
inner join film_actor as fa on a.actor_id = fa.actor_id
inner join film as f on fa.film_id = f.film_id;



-- find out the actor_id the movie_name only for those movies which has a length of more then 100

-- get the actor_id and the number of movis he has done in his whole career.

-- get the title and the film_id for the movies who has waiting  of the nc-17 and sort all the movie based on descending order of film_id










