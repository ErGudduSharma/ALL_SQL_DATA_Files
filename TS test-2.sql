

-- 1. Average Quantity Sold per Product
 select sale_id, product_name, avg(quantity_sold) from table group by sale_id; -- 10

-- 2. Number of distinct products sold per region
 select region, product_name, count(distinct product_name) from table group by region; -- 10

-- 3. Number of transactions per product per region
 select sale_id, region, count(*) from table group by region, product_name; -- 10

-- 4. Identify regions where more than 2 types of products were sold
 select sale_id, region, product_name, count(product_name) from table group by region having count(product_name) > 2;  -- 10

-- 5. Total quantity and average price per unit of 'Mobile' across all regions
 select sale_id, region, sum(quantity_sold) as total_quantity, avg(price_per_unit) from table where product_name like 'Mobile' group by region;  -- 10

-- 6. Find total sales revenue per year
 select sale_id, extract(year from sale_date), sum(price_per_unit) from table group by sale_id, extract(year from sale_date) order by sale_id; -- 0

-- correct ans --> select sum(quantity*price) from table groupby year(sale_date);

-- 7. Monthly breakdown per year (uses both YEAR and
 select product_name, extract(year from sale_date) as per_year, extract(month from sale_date) as per_month, sum(price_per_unit) from table group by per_year; -- 0

-- correct ans ---> select sum(quantity*price) from table group by year(sale_date), month(sale_date);

