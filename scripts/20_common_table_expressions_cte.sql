
/* -----------------------------------------------------------------------------------------------------------------------------------------
  File: 20_common_table_expressions_cte.sql
  Author: Muhammad Arsalan
  DB: SalesDB (SQL Server)
  Purpose: ADVANCE SQL TECHNIQUES : Common Table Expressions (CTE), Non-Recursive CTE, Recursive CTE
-------------------------------------------------------------------------------------------------------------------------------------------- */

-- =======================================================
--          ADVANCE SQL TECHNIQUES
-- =======================================================
-- =======================================================
--      COMMON TABLE EXPRESSIONS (CTE)
-- =======================================================
-- -------------------------------------------------------
--  1) NON-RECURSIVE CTE
--      a) Standalone CTE
--      b) Multiple Standalone CTE
--      c) Nested CTE
--
--  2) RECURSIVE CTE
-- -------------------------------------------------------


-- =======================================================
--          1) NON-RECURSIVE CTE
-- =======================================================

-- -------------------------------------------------------
--  a) STANDALONE CTE
-- -------------------------------------------------------

-- Small Project:
-- Step 1: Find the total sales per customer

WITH CTE_TotalSales AS
(
    SELECT
        customerID,
        SUM(Sales) AS TotalSales
    FROM orders
    GROUP BY customerid
    -- ORDER BY customerid
)

-- CTE RULE:
-- You can't use ORDER BY directly within the CTE


-- -------------------------------------------------------
--  b) MULTIPLE STANDALONE CTE
-- -------------------------------------------------------

-- Step 2: Find the last order date for each customer

, CTE_LastOrder AS
(
    SELECT
        customerid,
        MAX(OrderDate) AS LastOrder
    FROM orders
    GROUP BY customerid
)


-- -------------------------------------------------------
--  c) NESTED CTE
-- -------------------------------------------------------

-- Step 3: Rank customers based on total sales per customer

, CTE_CustomerRank AS
(
    SELECT
        customerID,
        TotalSales,
        RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
    FROM CTE_TotalSales
)

-- Step 4: Segment customers based on their total sales

, CTE_CustomerSegment AS
(
    SELECT
        customerID,
        CASE
            WHEN TotalSales > 100 THEN 'High'
            WHEN TotalSales > 50 THEN 'Medium'
            ELSE 'Low'
        END AS CustomerSegment
    FROM CTE_TotalSales
)


-- -------------------------------------------------------
--  MAIN QUERY
-- -------------------------------------------------------

SELECT
    C.customerid,
    C.firstname,
    C.lastname,
    cts.totalsales,
    cls.LastOrder,
    ccr.CustomerRank,
    ccs.CustomerSegment
FROM customers AS C
LEFT JOIN CTE_TotalSales AS cts
    ON C.customerid = cts.customerID
LEFT JOIN CTE_LastOrder AS cls
    ON C.customerid = cls.customerid
LEFT JOIN CTE_CustomerRank AS ccr
    ON C.customerid = ccr.customerid
LEFT JOIN CTE_CustomerSegment AS ccs
    ON C.customerid = ccs.customerid
-- ORDER BY C.customerid

-- You can sort the data in Main Query


-- =======================================================
--              2) RECURSIVE CTE
-- =======================================================

-- -------------------------------------------------------
--  TASK 1: GENERATE NUMBERS FROM 1 TO 20
-- -------------------------------------------------------

-- CTE Query

WITH Series AS
(
    -- Anchor Query
    SELECT
        1 AS MyNumber

    UNION ALL

    -- Recursive CTE
    SELECT
        MyNumber+1
    FROM Series
    WHERE MyNumber < 20
)

-- Main Query

SELECT *
FROM Series;

-- Control how many recursions you have

OPTION(MAXRECURSION 100);


-- -------------------------------------------------------
--  TASK 2: EMPLOYEE HIERARCHY
-- -------------------------------------------------------

/*
   Show the employee hierarchy by displaying each
   employee's level within the organization.
*/

WITH CTE_Emp_Hierarchy AS
(
    -- Anchor Query
    SELECT
        employeeid,
        CONCAT(firstname,' ',lastname) AS Employee_Name,
        department,
        managerid,
        1 AS Level
    FROM employees
    WHERE managerid IS NULL

    UNION ALL

    -- Recursive CTE
    SELECT
        E.employeeid,
        CONCAT(firstname,' ',lastname) AS Employee_Name,
        E.department,
        E.managerid,
        Level + 1
    FROM employees AS E
    INNER JOIN CTE_Emp_Hierarchy AS ceh
        ON E.managerid = ceh.employeeid
)

-- Main Query

SELECT *
FROM CTE_Emp_Hierarchy;

