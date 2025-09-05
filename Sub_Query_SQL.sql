use world;

select * from city;
select population from city where population > 183377;

-- subquery
select name, population from city where population > (select population from city where name = 'Batna');

select name, population from city where population > (select population from city where name = 'Batna');



select district from city where name = 'amsterdam';

-- now the get of the city where the district is same as of the district for amsterdam
select name from city where district = (select district from city where name = 'amsterdam');

select * from country;
-- get the country code and the country name where the continent matches with the continent of the country albania
select code, name from country where name = 'Albania';
select code, name from country where continent = (select continent from country where name = 'Albania');

-- get the continante the name of the country where lifeexpactency matches with the life expectency of the country with cook islands
select lifeexpectancy from country where name = 'Cook Islands';
select name, continent from country where lifeexpectancy = (select lifeexpectancy from country where name = 'cook islands');


-- get the country code and the continent and gnp value for the countries where the region do not match with the
-- region of the country name as benin
select region from country where name = 'benin';
select code, continent, gnp from country where region != (select region from country where name = 'benin');


-- nested query / subquery

-- single row subquery --> single row return hogi
-- multi-row subquery ---> multi row niklti h ...under wali query se


-- i need to get the country name and the population for all the countries availabel in the continent europe
select name, population from country where continent = 'europe';

select name, population from country where name = (select name, population from country where continent = 'europe');

-- singl row subquery ke under =, >, <, <=, => ye sb use nhi hote h

select name, population, continent from country where name in (select name from country where continent = 'europe');

-- i need to get the country name and the ecountry code where life expectancy match with the life expectency of th ecountry name is bahamas
select name, code from country where lifeexpectancy in (select lifeexpectancy from country where name = 'bahamas');




