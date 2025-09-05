-- Query the list of CITY names from STATION which have vowels (i.e., a, e, i, o, and u)
--  as both their first and last characters. Your result cannot contain duplicates.

SELECT DISTINCT first_name 
FROM actor
WHERE LOWER(SUBSTRING(first_name, 1, 1)) not IN ('a', 'e', 'i', 'o', 'u')
  AND LOWER(RIGHT(first_name, 1)) not IN ('a', 'e', 'i', 'o', 'u');
  
  
-- Query the list of CITY names from STATION that do not start with vowels. Your result cannot contain duplicates.
SELECT DISTINCT first_name FROM actor
WHERE LOWER(SUBSTRING(first_name, 1, 1)) not IN ('a', 'e', 'i', 'o', 'u');

-- Query the list of CITY names from STATION that do not end with vowels. Your result cannot contain duplicates.
select distinct first_name from actor 
where lower(right(first_name,1)) not in ('a', 'e', 'i', 'o', 'u');


select * from students;
select first_name from students where first_name like '%___';

select first_name from students where gender = 'f' order by right(first_name,3);



CREATE TABLE Students1 (
    ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Marks INT
);


INSERT INTO Students1 (ID, Name, Marks) VALUES
(1, 'Ashley', 81),
(2, 'Samantha', 75),
(4, 'Julia', 76),
(3, 'Belvet', 84);

select * from students1;

-- Query the Name of any student in STUDENTS who scored higher than  Marks. Order your output by the last three characters of each name.
-- If two or more students both have names ending in the same last three characters (i.e.: Bobby, Robby, etc.), secondary sort them by ascending ID.

select Name from Students1 where Marks > 75
order by right(Name, 3), ID ASC;

-- Query the following two values from the STATION table:
	-- 1. The sum of all values in LAT_N rounded to a scale of  decimal places.
	-- 2. The sum of all values in LONG_W rounded to a scale of  decimal places.

select round(sum(lat_n), 2), round(sum(long_w),2) from station;

-- Query the greatest value of the Northern Latitudes (LAT_N) from STATION that is less than . Truncate your answer to  decimal places.
select truncate(max(lat_n), 4) from station where lat_n < 137.2345;

-- Query the Western Longitude (LONG_W) for the largest Northern Latitude (LAT_N) in STATION that is less than . Round your answer to  decimal places.
select round(long_w, 4) from station
where lat_n = (select max(lat_n) from station where lat_n < 137.2345);


-- Consider  and  to be two points on a 2D plane.
	--  happens to equal the minimum value in Northern Latitude (LAT_N in STATION).
	--  happens to equal the minimum value in Western Longitude (LONG_W in STATION).
	--  happens to equal the maximum value in Northern Latitude (LAT_N in STATION).
	--  happens to equal the maximum value in Western Longitude (LONG_W in STATION).
	-- Query the Manhattan Distance between points  and  and round it to a scale of  decimal places.
    
-- where, 
	   -- Point P1 → (min(LAT_N), min(LONG_W)) ,
	   -- Point P2 → (max(LAT_N), max(LONG_W)) , 
       
-- Manhattan Distance Formula in 2D:- 
-- D = |x1 - x2| + |y1 - y2|

SELECT ROUND((ABS(MAX(LAT_N) - MIN(LAT_N)) + ABS(MAX(LONG_W) - MIN(LONG_W))),4) AS manhattan_distance FROM STATION;


-- Consider  and  to be two points on a 2D plane where  are the respective minimum and maximum values of Northern Latitude (LAT_N) and 
-- are the respective minimum and maximum values of Western Longitude (LONG_W) in STATION.
-- Query the Euclidean Distance between points  and  and format your answer to display  decimal digits.

-- Euclidean Distance formula:
-- D = 1/2[ (x2−x1)^2 + (y2−y1)^2 ]
	​
select  
    round(sqrt(power(max(lat_n) - min(lat_n), 2) + power(max(long_w) - min(long_w), 2)), 4) 
as euclidean_distance
from station;







