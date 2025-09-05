-- group-by .... similar values ka group bnana 
-- group by...creating a  group of pepole with same values

-- group by ke sath agg function he kam aayenge...or koi function kam nhi ayenge
select sum(amount) from payment where customer_id = 1;
select sum(amount) from payment where customer_id = 2;
select sum(amount) from payment where customer_id = 3;

-- in case hmne kisi column ke sath group by kiya to usi column ko select kr skte ho otherwise nhi
select customer_id from payment group by customer_id;

select customer_id, count(amount), sum(amount) from payment group by customer_id;

select amount, count(amount), sum(amount) from payment group by amount;

select *  from payment;
-- Question... get the total time of rental id
	-- the sum of amount spended and the max rental value for each staff
select staff-id, count(rental_id), sum(amount), max(payment_id) from payment group by staff_id;


