/* -----------------------------------------------------------------------------------------------------------------------------------------
  File: 19_ctas_temporary_tables.sql
  Author: Muhammad Arsalan
  DB: SalesDB (SQL Server)
  Purpose: ADVANCE SQL TECHNIQUES : CTAS (CREATE TABLE AS SELECT), Classical Method, Temporary Tables
-------------------------------------------------------------------------------------------------------------------------------------------- */

-- =======================================================
--              ADVANCE SQL TECHNIQUES
-- =======================================================
-- =======================================================
--  CTAS (CREATE TABLE AS SELECT)
-- =======================================================
-- -------------------------------------------------------
--  1) CREATE & INSERT (Classical Method)
-- -------------------------------------------------------

-- Create a new table using Classical Method (SELECT / INSERT)

/*
CREATE TABLE TABLE_NAME
(
    ID INT PRIMARY KEY,
    NAME VARCHAR(50) NOT NULL,
    SCORE INT NOT NULL,
    EMAIL VARCHAR(40) UNIQUE

-- INSERT
)

INSERT INTO TABLE_NAME
VALUES
    (1,'Maria',350,'maria@gmail.com'),
    (2,'John',200,'john@gmail.com')
*/


-- -------------------------------------------------------
--  2) CTAS (CREATE TABLE AS SELECT)
-- -------------------------------------------------------

/*
   Create a table that shows the total number of orders
   in each month.
*/

SELECT
    DATENAME(MONTH,orderdate) AS OrderMonths,
    COUNT(OrderID) AS TotalOrders
    INTO dbo.MontlySales
FROM dbo.orders
GROUP BY DATENAME(MONTH,orderdate);

-- Show the CTAS Table
SELECT *
FROM MontlySales;

-- -------------------------------------------------------
--  DROP CTAS TABLE
-- -------------------------------------------------------

-- Drop the created CTAS table

DROP TABLE MontlySales;


/* -------------------------------------------------------
   REFRESH CTAS TABLE
   How to Refresh CTAS or How to UPDATE a TABLE in CTAS
------------------------------------------------------- */

-- Check if the table exists and drop it before recreating

IF OBJECT_ID('dbo.MontlySales','U') IS NOT NULL
    DROP TABLE dbo.MontlySales
GO

-- Recreate the CTAS Table

SELECT
    DATENAME(MONTH,orderdate) AS OrderMonths,
    COUNT(OrderID) AS TotalOrders
    INTO dbo.MontlySales
FROM dbo.orders
GROUP BY DATENAME(MONTH,orderdate);


-- =======================================================
--              TEMPORARY TABLES
-- =======================================================

-- -------------------------------------------------------
--  TEMP (Temporary Tables)
-- -------------------------------------------------------

/*
   Create a temporary table using SELECT INTO,
   display its records, delete specific records,
   and create a permanent table from it.
*/

-- Create a Temporary Table

SELECT *
INTO #OrderTest
FROM orders;

-- Show the Temporary Table

SELECT *
FROM #OrderTest;

-- Delete Delivered Orders from Temporary Table

DELETE #OrderTest
WHERE orderstatus = 'Delivered';

-- Create a Permanent Table using Temporary Table

SELECT *
INTO dbo.OrderTest
FROM #OrderTest;

-- Show the Permanent Table

SELECT *
FROM OrderTest;
