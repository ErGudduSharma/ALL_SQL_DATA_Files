-- create database test;
use test;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Grade INT,
    City VARCHAR(50)
);

CREATE TABLE Marks (
    RecordID INT PRIMARY KEY,
    StudentID INT,
    Subject VARCHAR(50),
    Mark INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- Insert into Students
INSERT INTO Students (StudentID, Name, Age, Grade, City) VALUES
(1, 'Alice', 14, 9, 'New York'),
(2, 'Bob', 15, 10, 'Los Angeles'),
(3, 'Charlie', 14, 9, 'Chicago'),
(4, 'David', 16, 11, 'New York'),
(5, 'Eve', 15, 10, 'Chicago');

-- Insert into Marks
INSERT INTO Marks (RecordID, StudentID, Subject, Mark) VALUES
(1, 1, 'Math', 85),
(2, 1, 'Science', 90),
(3, 2, 'Math', 78),
(4, 2, 'Science', 88),
(5, 3, 'Math', 95),
(6, 3, 'Science', 89),
(7, 4, 'Math', 80),
(8, 4, 'Science', 70),
(9, 5, 'Math', 88),
(10, 5, 'Science', 92);

-- Get the student name with the starting 3 characters from name for grade=9
SELECT SUBSTRING(Name, 1, 3) AS 'select'
FROM Students WHERE Grade = 9;

-- Find the marks of all subjects for the student named "Charlie" with 10% grace marks
SELECT m.Subject, m.Mark, ROUND(m.Mark * 1.1, 0) AS GraceMark
FROM Marks m
JOIN Students s ON m.StudentID = s.StudentID
WHERE s.Name = 'Charlie';

-- List the names of students who scored more than 90 in Science
SELECT s.Name
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
WHERE m.Subject = 'Science' AND m.Mark > 90;

-- Find the total marks scored by each student across all subjects
SELECT s.Name, SUM(m.Mark) AS TotalMarks
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
GROUP BY s.StudentID, s.Name;

-- Display the name and total marks of the top-scoring student in Science
SELECT s.Name, SUM(m.Mark) AS TotalScienceMarks
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
WHERE m.Subject = 'Science'
GROUP BY s.StudentID, s.Name
ORDER BY TotalScienceMarks DESC
LIMIT 1;

-- List all students who have scored more than the average marks in Math
SELECT s.Name
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
WHERE m.Subject = 'Math' 
AND m.Mark > (SELECT AVG(Mark) FROM Marks WHERE Subject = 'Math');


-- Set 2: Employees and Projects

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE,
    manager_id INT
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    rating INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

-- Insert into Employees
INSERT INTO Employees (emp_id, emp_name, department, salary, joining_date, manager_id) VALUES
(1, 'Alice Johnson', 'IT', 75000, '2018-06-15', 5),
(2, 'Bob Smith', 'HR', 60000, '2019-08-10', 6),
(3, 'Charlie Brown', 'Finance', 82000, '2017-02-25', 5),
(4, 'David Williams', 'IT', 72000, '2020-11-20', 5),
(5, 'Emma Wilson', 'IT', 95000, '2015-09-05', NULL),
(6, 'Franklin Adams', 'HR', 88000, '2016-04-30', NULL),
(7, 'Grace Kelly', 'Finance', 91000, '2018-03-12', 6);

-- Insert into Projects
INSERT INTO Projects (project_id, emp_id, project_name, start_date, end_date, rating) VALUES
(101, 1, 'AI Implementation', '2021-01-10', '2021-12-15', 5),
(102, 2, 'Recruitment Analysis', '2021-03-01', '2021-09-30', 4),
(103, 3, 'Budget Forecasting', '2020-07-20', '2021-06-30', 3),
(104, 4, 'Cloud Migration', '2021-06-15', '2022-05-20', 4),
(105, 1, 'Cybersecurity Audit', '2022-01-01', '2022-11-30', 4),
(106, 5, 'System Upgrade', '2019-05-10', '2020-04-15', 5),
(107, 6, 'Employee Training', '2020-01-15', '2021-12-30', 3),
(108, 7, 'Financial Risk Model', '2019-10-10', '2021-09-30', 5);

-- Find employees who have the lowest salary in the company
SELECT emp_name, salary
FROM Employees
WHERE salary = (SELECT MIN(salary) FROM Employees);

-- Find the department with the highest average salary
SELECT department, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department
ORDER BY avg_salary DESC
LIMIT 1;

-- Find the name of the manager of Alice Johnson
SELECT m.emp_name AS manager_name
FROM Employees e
JOIN Employees m ON e.manager_id = m.emp_id
WHERE e.emp_name = 'Alice Johnson';


-- Get the total number of projects completed per employee, sorted by the highest count
SELECT e.emp_name, COUNT(p.project_id) AS project_count
FROM Employees e
LEFT JOIN Projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.emp_name
ORDER BY project_count DESC;

-- Calculate the running total of salaries in the company based on joining date
SELECT emp_name, joining_date, salary,
       SUM(salary) OVER (ORDER BY joining_date) AS running_total
FROM Employees;

-- Find the number of employees who joined after 2018
SELECT COUNT(*) AS employees_joined_after_2018
FROM Employees
WHERE YEAR(joining_date) > 2018;


-- Find the total number of projects handled by each employee
SELECT e.emp_name, COUNT(p.project_id) AS total_projects
FROM Employees e
LEFT JOIN Projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.emp_name;

-- Find employees whose salary is above the average salary of their department
SELECT e.emp_name, e.department, e.salary
FROM Employees e
WHERE e.salary > (
    SELECT AVG(salary) 
    FROM Employees 
    WHERE department = e.department
);

-- Find the employee id, name, and department who don't have any manager
SELECT emp_id, emp_name, department
FROM Employees
WHERE manager_id IS NULL;

-- Set 3: Books and Orders

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2),
    publication_year INT
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    book_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    quantity INT,
    book_price DECIMAL(10,2),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Insert into Books
INSERT INTO Books (book_id, title, author, genre, price, publication_year) VALUES
(1, 'The Spirit Patient', 'Alan McIntoshie', 'Thriller', 15.99, 2019),
(2, 'Where the Crowded Stop', 'Dash Owner', 'Mystery', 16.98, 2018),
(3, 'Atomic Habits', 'James Clear', 'Self-help', 21.50, 2018),
(4, 'The Midnight Library', 'Matt Haig', 'Fiction', 17.25, 2020),
(5, 'Educated', 'Tara Westover', 'Memoir', 14.12, 2018),
(6, 'Sapiens', 'Yuval Noah Harari', 'History', 22.89, 2018),
(7, 'The Alchemist', 'Paulo Coelho', 'Fiction', 12.59, 1988);

-- Insert into Orders
INSERT INTO Orders (order_id, book_id, customer_name, order_date, quantity, book_price) VALUES
(101, 1, 'John Doe', '2023-01-13', 2, 31.98),
(102, 2, 'Jane Smith', '2023-02-10', 1, 16.98),
(103, 3, 'Alice Johnson', '2023-03-05', 3, 64.50),
(104, 4, 'David Brown', '2023-04-13', 1, 17.25),
(105, 1, 'Regina Watson', '2023-05-08', 4, 63.96),
(106, 6, 'Michael Lee', '2023-06-08', 2, 45.78),
(107, 5, 'Emma Davis', '2023-07-16', 1, 14.12),
(108, 5, 'Olivia Taylor', '2023-08-01', 2, 28.24),
(109, 7, 'Daniel Martinez', '2023-09-05', 3, 37.77),
(110, 2, 'Lucia White', '2023-10-23', 2, 33.96);

-- Find the most expensive book in the store
SELECT title, price
FROM Books
ORDER BY price DESC
LIMIT 1;

-- Find books whose price is higher than the average price of books in the same genre
SELECT b1.title, b1.genre, b1.price
FROM Books b1
WHERE b1.price > (
    SELECT AVG(b2.price)
    FROM Books b2
    WHERE b2.genre = b1.genre
);

-- Find the total revenue generated by each author
SELECT b.author, SUM(o.quantity * o.book_price) AS total_revenue
FROM Books b
JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_revenue DESC;

-- Provide the result of books based on the price (in descending order)

SELECT title, price
FROM Books
ORDER BY price DESC;

-- Compute the running total of revenue from book sales over time
SELECT o.order_date, 
       SUM(o.quantity * o.book_price) OVER (ORDER BY o.order_date) AS running_total_revenue
FROM Orders o
GROUP BY o.order_date
ORDER BY o.order_date;

-- Find books written by the same author
SELECT author, GROUP_CONCAT(title) AS books
FROM Books
GROUP BY author
HAVING COUNT(*) > 1;

-- Find the book that generated the highest total revenue
SELECT b.title, SUM(o.quantity * o.book_price) AS total_revenue
FROM Books b
JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY total_revenue DESC
LIMIT 1;

-- Find customers who placed more than one order
SELECT customer_name, COUNT(*) AS order_count
FROM Orders
GROUP BY customer_name
HAVING COUNT(*) > 1;

-- Find the book name and price with the second-highest price
SELECT title, price
FROM Books
ORDER BY price DESC
LIMIT 1 OFFSET 1;


-- Find authors who have written multiple books and count how many books they have written
SELECT author, COUNT(*) AS book_count
FROM Books
GROUP BY author
HAVING COUNT(*) > 1;


-- Set 4: Customers, Products, and Sales

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert into Customers
INSERT INTO Customers (customer_id, name, region) VALUES
(1, 'Alice Smith', 'North'),
(2, 'Bob Johnson', 'South'),
(3, 'Charlie Lee', 'East'),
(4, 'Diana Prince', 'West');

-- Insert into Products
INSERT INTO Products (product_id, name, category, price) VALUES
(101, 'Laptop', 'Electronics', 1000.00),
(102, 'Smartphone', 'Electronics', 700.00),
(103, 'Office Chair', 'Furniture', 150.00),
(104, 'Desk Lamp', 'Furniture', 40.00);

-- Insert into Sales
INSERT INTO Sales (sale_id, customer_id, product_id, sale_date, quantity) VALUES
(1001, 1, 101, '2024-03-15', 1),
(1002, 1, 104, '2024-03-20', 2),
(1003, 2, 102, '2024-03-10', 1),
(1004, 3, 103, '2024-03-15', 3),
(1005, 3, 101, '2024-03-01', 1),
(1006, 4, 102, '2024-03-05', 2),
(1007, 1, 103, '2024-03-10', 1),
(1008, 2, 104, '2024-03-12', 4);


-- Find the total quantity sold and total revenue for each product category
SELECT p.category, 
       SUM(s.quantity) AS total_quantity,
       SUM(s.quantity * p.price) AS total_revenue
FROM Sales s
JOIN Products p ON s.product_id = p.product_id
GROUP BY p.category;


-- List names of customers who made purchases after March 1, 2024
SELECT DISTINCT c.name
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
WHERE s.sale_date > '2024-03-01';

-- Find the names of customers who have purchased a product from the "Electronics" category
SELECT DISTINCT c.name
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
JOIN Products p ON s.product_id = p.product_id
WHERE p.category = 'Electronics';


-- Find each customer's most recent sale date
SELECT c.name, MAX(s.sale_date) AS most_recent_sale
FROM Customers c
LEFT JOIN Sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.name;

-- Show each sale with a running total of quantity sold within its product category
SELECT s.sale_id, p.category, s.quantity,
       SUM(s.quantity) OVER (PARTITION BY p.category ORDER BY s.sale_date) AS running_total
FROM Sales s
JOIN Products p ON s.product_id = p.product_id;


-- Set 5: Employees and Departments

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Employees2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT,
    salary DECIMAL(10,2),
    manager_id INT,
    joining_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Insert into Departments
INSERT INTO Departments (dept_id, dept_name, location) VALUES
(101, 'Engineering', 'New York'),
(102, 'HR', 'London'),
(103, 'Finance', 'Toronto');

-- Insert into Employees2
INSERT INTO Employees2 (emp_id, emp_name, dept_id, salary, manager_id, joining_date) VALUES
(1, 'Alex', 101, 70000.00, NULL, '2020-01-15'),
(2, 'Bob', 101, 50000.00, 1, '2021-03-10'),
(3, 'Charlie', 102, 60000.00, 1, '2022-06-25'),
(4, 'David', 103, 40000.00, 2, '2023-02-01'),
(5, 'Eva', NULL, 55000.00, 3, '2024-07-01');

-- List employees with their department names
SELECT e.emp_name, d.dept_name
FROM Employees2 e
JOIN Departments d ON e.dept_id = d.dept_id;

-- List all employees, including those without a department
SELECT e.emp_name, d.dept_name
FROM Employees2 e
LEFT JOIN Departments d ON e.dept_id = d.dept_id;


-- Find all employee-manager pairs sql
SELECT e.emp_name AS employee, m.emp_name AS manager
FROM Employees2 e
LEFT JOIN Employees2 m ON e.manager_id = m.emp_id;


-- Total salary per department sql
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM Departments d
LEFT JOIN Employees2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;


-- Get total salary of employees joined each year sql
SELECT YEAR(joining_date) AS join_year, SUM(salary) AS total_salary
FROM Employees2
GROUP BY YEAR(joining_date)
ORDER BY join_year;


-- Find average salary of employees joined in each department in 2023 sql
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employees2 e
JOIN Departments d ON e.dept_id = d.dept_id
WHERE YEAR(e.joining_date) = 2023
GROUP BY d.dept_id, d.dept_name;


-- Number of employees per department per year sql
SELECT d.dept_name, YEAR(e.joining_date) AS join_year, COUNT(*) AS employee_count
FROM Employees2 e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name, YEAR(e.joining_date)
ORDER BY d.dept_name, join_year;

-- Get employee count per department (including departments with no employees)
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM Departments d
LEFT JOIN Employees2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Monthly new hires per department
SELECT d.dept_name, 
       YEAR(e.joining_date) AS join_year,
       MONTH(e.joining_date) AS join_month,
       COUNT(*) AS new_hires
FROM Employees2 e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name, YEAR(e.joining_date), MONTH(e.joining_date)
ORDER BY d.dept_name, join_year, join_month;


-- Find managers and the number of departments they manage employees in sql

SELECT m.emp_name AS manager_name, 
       COUNT(DISTINCT e.dept_id) AS departments_managed
FROM Employees2 e
JOIN Employees2 m ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name;

-- Theoretical Questions

-- What is RDBMS? Explain in detail ??
	-- RDBMS (Relational Database Management System) is a database management system based on the relational model. 
	-- It organizes data into tables (relations) consisting of rows and columns, with a unique key identifying each row. 
	-- RDBMS ensures data integrity through constraints like primary keys, foreign keys, and other rules.
	--  It uses SQL (Structured Query Language) for data manipulation and definition. 
	-- Popular examples include MySQL, PostgreSQL, Oracle, and SQL Server.
	--  RDBMS supports ACID properties (Atomicity, Consistency, Isolation, Durability) to ensure reliable transaction processing.

-- What is normalization? Explain in detail with example ???
	-- Normalization is the process of organizing data in a database to reduce redundancy and improve data integrity. 
	-- It involves dividing large tables into smaller, 
	-- related tables and defining relationships between them. The main normal forms are:
		-- 1NF: Eliminate repeating groups, ensure atomic values
		-- 2NF: Remove partial dependencies (all non-key attributes depend on the whole primary key)
		-- 3NF: Remove transitive dependencies (no non-key attribute depends on another non-key attribute)
		-- Example: In an unnormalized table storing customer orders, we might have customer details repeated for each order. 
		-- After normalization, we'd have separate tables for customers and orders, linked by a customer ID foreign key.

-- Explain the difference between DDL, DML, and DCL with examples ??
	-- DDL (Data Definition Language): Used to define and modify database structure. Examples: CREATE, ALTER, DROP, TRUNCATE
	-- DML (Data Manipulation Language): Used to manipulate data within database objects. Examples: SELECT, INSERT, UPDATE, DELETE
	-- DCL (Data Control Language): Used to control access to data in the database. Examples: GRANT, REVOKE