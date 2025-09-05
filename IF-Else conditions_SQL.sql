-- IF-Else conditions --

select * from payment;

-- if(condition, val1, val2)  for single condtion
select amount, if (amount > 4.2, 'higher', 'lower') as categories from payment;

-- using of  case-else .....for multiple conditions --

select *, 
	case 
		when amount < 2 then 'low' 
		when amount between 3 and 5 then 'medium'
		when amount >= 5 and amount < 8 then 'high'
	else 'not decided' end as categories from payment;

