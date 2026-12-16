/* -----------------------------------------------------------------------------------------------------------------------------------------
  File: 21_stored_procedures.sql
  Author: Muhammad Arsalan
  DB: SalesDB (SQL Server)
  Purpose: ADVANCE SQL TECHNIQUES : Stored Procedures, Parameters, TRY...CATCH, Error Handling, Mini Project
-------------------------------------------------------------------------------------------------------------------------------------------- */

-- =======================================================
--              ADVANCE SQL TECHNIQUES
-- =======================================================
-- =======================================================
--                  STORED PROCEDURES
-- =======================================================


-- -------------------------------------------------------
--  STEP 01: WRITE A QUERY
-- -------------------------------------------------------

/*
   For USA customers, find the total number of customers
   and the average score.
*/

SELECT
    COUNT(*) AS TotalNrOfCustomers,
    AVG(Score) AS AvgScore
FROM customers
WHERE Country = 'USA';


-- -------------------------------------------------------
--  STEP 02: CREATE A STORED PROCEDURE
-- -------------------------------------------------------

-- Turn the above query into a Stored Procedure

CREATE PROCEDURE GetCustomersSummaryUSA AS
BEGIN
    SELECT
        COUNT(*) AS TotalNrOfCustomers,
        AVG(Score) AS AvgScore
    FROM customers
    WHERE Country = 'USA'
END;


-- -------------------------------------------------------
--  STEP 03: EXECUTE THE STORED PROCEDURE
-- -------------------------------------------------------

EXEC GetCustomersSummaryUSA;


-- =======================================================
--              STORED PROCEDURE | GERMANY
-- =======================================================

-- -------------------------------------------------------
--  STEP 01: WRITE A QUERY
-- -------------------------------------------------------

/*
   For Germany customers, find the total number of customers
   and the average score.
*/

SELECT
    COUNT(*) AS TotalNrOfCustomers,
    AVG(Score) AS AvgScore
FROM customers
WHERE country = 'Germany';


-- -------------------------------------------------------
--  STEP 02: CREATE A STORED PROCEDURE
-- -------------------------------------------------------

-- Turn the above query into a Stored Procedure

CREATE OR ALTER PROCEDURE getCustomersSummaryGermany AS
BEGIN
    SELECT
        COUNT(*) AS TotalNrOfCustomers,
        AVG(Score) AS AvgScore
    FROM customers
    WHERE country = 'Germany';
END;


-- -------------------------------------------------------
--  STEP 03: EXECUTE THE STORED PROCEDURE
-- -------------------------------------------------------

EXEC GetCustomersSummaryGermany;


-- =======================================================
--              AVOID CODE REPETITION
-- =======================================================

/*
   AVOID REPETITIONS:

   If you notice repeated code in your project,
   it is a sign that your code can be improved.
*/


-- =======================================================
--                  MINI PROJECT
-- =======================================================

-- -------------------------------------------------------
--  DEFINE STORED PROCEDURE
-- -------------------------------------------------------

ALTER PROCEDURE GetCustomersSummary
    @Country NVARCHAR(50) = 'USA'
AS
BEGIN
    BEGIN TRY

        DECLARE @TotalCustomers INT, @AvgScore FLOAT;


        -- ==============================================
        --  STEP 01: PREPARE & CLEANUP DATA
        -- ==============================================

        -- Check for NULL scores and update them to 0

        IF EXISTS (
            SELECT 1
            FROM customers
            WHERE country = 'USA'
            AND score IS NULL
        )
        BEGIN
            PRINT('Updating NULL Score to 0');

            UPDATE customers
            SET score = 0
            WHERE score IS NULL
            AND country = @Country;
        END
        ELSE
        BEGIN
            PRINT('No NULL Score Found');
        END;


        -- ==============================================
        --  STEP 02: GENERATING SUMMARY REPORTS
        -- ==============================================

        -- Find the total number of customers and average
        -- score for a specific country

        SELECT
            @TotalCustomers = COUNT(*),
            @AvgScore = AVG(Score)
        FROM customers
        WHERE country = @Country;


        -- Display Customer Summary

        PRINT('Total Customers From ' + @country + ': ' + CAST(@TotalCustomers AS NVARCHAR));

        PRINT('Average Score From ' + @country + ': ' + CAST(@AvgScore AS NVARCHAR));


        -- ------------------------------------------------
        --  FIND TOTAL ORDERS AND TOTAL SALES
        -- ------------------------------------------------

        -- Find the total number of orders and total sales
        -- for a specific country

        SELECT
            COUNT(orderid) AS TotalNrOfOrders,
            SUM(Sales) AS TotalSales
            -- 1/0 For Error
        FROM orders AS O
        JOIN customers AS C
            ON O.customerid = C.customerid
        WHERE country = @Country;


    END TRY

    -- ==============================================
    --  ERROR HANDLING
    -- ==============================================

    BEGIN CATCH

        PRINT('An error occured');

        PRINT('Error Message: ' + CAST(ERROR_MESSAGE() AS NVARCHAR));

        PRINT('Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR));

        PRINT('Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR));

        PRINT('Error Procedure: ' + CAST(ERROR_PROCEDURE() AS NVARCHAR));

    END CATCH
END;
GO


-- -------------------------------------------------------
--  STEP 03: EXECUTE THE STORED PROCEDURE
-- -------------------------------------------------------

-- Execute for Germany

EXEC GetCustomersSummary @Country = 'Germany';

