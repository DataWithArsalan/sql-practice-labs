/* -----------------------------------------------------------------------------------------------------------------------------------------
  File: 22_sql_triggers.sql
  Author: Muhammad Arsalan
  DB: SalesDB (SQL Server)
  Purpose: ADVANCE SQL TECHNIQUES : SQL Triggers, AFTER INSERT Trigger, Inserted Table, Employee Logs
-------------------------------------------------------------------------------------------------------------------------------------------- */

-- =======================================================
--              ADVANCE SQL TECHNIQUES
-- =======================================================
-- =======================================================
--                  SQL TRIGGERS
-- =======================================================

-- -------------------------------------------------------
--  STEPS FOR SQL TRIGGER
-- -------------------------------------------------------
--  1) CREATE LOG TABLE
--  2) CREATE TRIGGER ON TABLE
--  3) INSERT NEW DATA INTO TABLE
--  4) CHECK TRIGGER LOGS
-- -------------------------------------------------------


-- =======================================================
--                  1) CREATE LOG TABLE
-- =======================================================

/*
CREATE TABLE dbo.EmployeeLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(255),
    LogDate DATE
)
*/


-- =======================================================
--              2) CREATE TRIGGER ON TABLE
-- =======================================================

-- Create an AFTER INSERT Trigger on Employees Table

CREATE TRIGGER trg_AfterInsertEmployee ON dbo.employees
AFTER INSERT
AS
BEGIN

    -- Insert newly added employee details into EmployeeLogs

    INSERT INTO dbo.EmployeeLogs (EmployeeID, LogMessage, LogDate)
    SELECT
        EmployeeID,
        'New Employee Added = ' + CAST(EmployeeID AS VARCHAR),
        GETDATE()
    FROM inserted

END;


-- =======================================================
--              3) INSERT NEW DATA INTO TABLE
-- =======================================================

-- Insert a new employee record into Employees Table

INSERT INTO dbo.employees
VALUES
    (7, 'Maria', 'Lee', 'HR', '2000-12-25', 'F', 90000, 4);


-- =======================================================
--                  4) CHECK TRIGGER LOGS
-- =======================================================

-- Display all employee logs

SELECT *
FROM dbo.EmployeeLogs;
