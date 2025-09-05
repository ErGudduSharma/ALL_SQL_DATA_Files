-- Flow Control Functions ---> general function

use world;
select code, name, indepyear from country;

select code, name, if(name = 'Aruba', 'hey', 'hello'), indepyear from country;

-- for nested condition
select code, name, if(name = 'Aruba', 'hey', if(name = 'Angola', 'Terroist', 'Turism') ), indepyear from country;

-- but instead of if condition we are use case condition.....

-- syntex
-- case
	-- when condition then expression
    -- when condition then expression
    -- else expression
-- end

select code, name,
case
	when name = 'Aruba' then 'hey'
    when name = 'Angola' then 'hii'
    else 'Tourism' 
end as 'status'
from country;


-- agr country ka name A se start hoga to print A....S se h to print S ...otherwise country with another name

select name,
case 
when name like 'A%' then 'A'
when name like 'S%' then 'S'
else 'Country with another name'
end  as ' status'
from country;

-- Null value m koi bhi calculation kam nhin krti h....like Null*100 that will be zero

-- using ifnull -->

select name, indepyear, ifnull(indepyear,0) from country;

select count(indepyear), count(ifnull(indepyear, 0)) from country;


-- using nullif --> dono values equal ho to null return krega otherwise first value return krega

select name, continent, nullif( length(name), length(continent)) from  country;

select name, population,
case 
when population > 200000 then 'Developed country'
when population > 100000 then 'Developing Country'
else 'Under Developing'
end as 'Country_Status'
from country;


