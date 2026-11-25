/* -----------------------------------------------------------------------------------------------------------------------------------------
  File: 18_subqueries_functions.sql 
  Author: Muhammad Arsalan
  DB: SalesDB (SQL Server)
  Purpose: SQL SUB-QUERY : Result Types Sub-query, Location/Clause Based Sub-query, Dependancy
-------------------------------------------------------------------------------------------------------------------------------------------- */
-- =======================================================
--				SQL Subquery Functions  
-- =======================================================
-- =======================================================
--  SUBQUERY | RESULT TYPES 
-- =======================================================
-- -------------------------------------------------------
--  a) Scalar Sub-query
-- -------------------------------------------------------
SELECT 
	AVG(Price) AS Avg_Price
FROM products;

-- -------------------------------------------------------
--  b) Row Sub-query
-- -------------------------------------------------------
SELECT 
	product
FROM products;

-- -------------------------------------------------------
--  c) Table Sub-query
-- -------------------------------------------------------
SELECT *
FROM products;

SELECT
	productid,
	product,
	category,
	price
FROM products;


-- =======================================================
--  SUBQUERY | LOCATION/CLAUSE BASED 
-- =======================================================
-- -------------------------------------------------------
--  SUBQUERY | FROM CLAUSE
-- -------------------------------------------------------
/* 
   Find the products that have a price higher than the average 
   price of all products.
*/
-- Main Query
SELECT *
FROM (
	-- Sub-Query
	SELECT 
		productid,
		product,
		price,
		AVG(Price) OVER() AS Avg_Price
	FROM products
	) AS Avg_Price
	WHERE price > Avg_Price;

/* 
   Rank Customers based on their total amount of sales.
*/
-- Main Query
SELECT 
	*,
	RANK() OVER(ORDER BY Customer_Total_Sales DESC) AS Customer_Rank
FROM (
	-- Sub-Query
	SELECT 
		customerid,
		SUM(Sales) AS Customer_Total_Sales
	FROM orders
	GROUP BY Customerid
	) AS Customer_Total_Sales;


-- -------------------------------------------------------
--  SUBQUERY | SELECT
-- -------------------------------------------------------
/* 
   Show the product IDs, product names, prices,and the total number
   of orders.
*/
-- Main-Query
SELECT 
	productid,
	product,
	price,
	( SELECT COUNT(Orderid) FROM orders ) AS Total_Nr_Orders -- Sub-Query
FROM products;


-- -------------------------------------------------------
--  SUBQUERY | JOIN CLAUSE
-- ------------------------------------------------------- 
-- Show customer details along with their total sales.
-- Main-Query
-- Left Table
SELECT 
	C.customerid,
	CONCAT(firstname, ' ', lastname) AS customer_name,
	C.country,
	O.Total_Sales
FROM customers AS C
LEFT JOIN (
	-- Sub-Query
	-- Right Table
	SELECT 
		customerid,
		SUM(Sales) AS Total_Sales
	FROM orders
	GROUP BY customerid 
	) AS O
ON O.customerid = C.customerid;



-- Show all customer details and the total orders of each customer.
-- Main-Query
-- Left Table
SELECT 
	C.customerid,
	CONCAT(C.firstname, ' ', C.lastname) AS customer_name,
	C.country,
	O.Total_Nr_Orders
FROM customers AS C
LEFT JOIN (
	-- Sub-Query
	-- Right Table
	SELECT
		customerid,
		COUNT(orderid) AS Total_Nr_Orders
	FROM orders
	GROUP BY customerid
	) AS O
ON C.customerid = O.customerid;


-- -------------------------------------------------------
--  SUBQUERY | COMPARISON OPERATORS
-- ------------------------------------------------------- 
-------------------------------
       -- d) WHERE Clause Sub-query
-- a) Comparison Operators
-- b) Logical Operators
--------------
-- a) Comparison Operators
/*
	Find the products that have a price higher than the 
	average price of all products.
	This task we already solve using FROM Clause Sub-query
*/

-- Main-query
SELECT 
	productID,
	product,
	price,
	(SELECT AVG(Price) AS AvgPrice FROM products) AS AvgPrice
FROM products
WHERE Price > (SELECT AVG(Price) AS AvgPrice FROM products); -- Sub-query
--------------
         -- b) Logical Operators
-- a) IN
-- b) ANY
-- c) ALL
-- d) EXISTS


--------------
-- a) IN
-- Show the details of orders made by customers in Germany.
-- Main-query
SELECT *
FROM orders
WHERE customerid IN 
				(SELECT 
					customerid
				FROM customers
				WHERE country = 'Germany') -- Sub-query;


-- Show the details of orders for customers who are not from Germany.
-- Main-query
SELECT *
FROM orders
WHERE customerid NOT IN 
				(SELECT 
					customerid
				FROM customers
				WHERE country = 'Germany') -- Sub-query;

---------------
-- b) ANY
/*
	Find females employees whose salaries are greater than 
	the salary of any male employees
*/
-- Main-query
SELECT 
	employeeid,
	firstname,
	lastname,
	salary
FROM employees
WHERE gender = 'F'
AND
Salary > ANY (SELECT salary FROM employees WHERE gender = 'M');

---------------
-- c) ALL
/*
	Find females employees whose salaries are greater than 
	the salary of All male employees
*/
SELECT 
	employeeid,
	firstname,
	lastname,
	salary
FROM employees
WHERE gender = 'F'
AND Salary > ALL (SELECT salary FROM employees WHERE gender = 'M');

---------------
-- d) EXISTS
-- Show the details of orders made by customers in Germany
-- Main Query
SELECT *
FROM orders O
WHERE EXISTS (SELECT 1
				FROM customers C
				WHERE country = 'Germany'
				AND o.customerid = c.customerid);

-- Show the details of orders made by customers not in Germany
SELECT * 
FROM orders O
WHERE NOT EXISTS ( SELECT 1
				   FROM customers C
				   WHERE country = 'Germany'
				   AND O.customerid = C.customerid );


--------------------------------------------------------
--							Dependancy Based Sub-Query
-- a) Correlated 
-- b) Non-Correlated 
----------------
-- a) Correlated
-- Show all customers details and find the total orders of each customer
SELECT 
*,
(SELECT COUNT(*) FROM orders AS O WHERE O.customerid = C.customerid) AS TotalSales
FROM customers  AS C



