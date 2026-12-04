
USE Practices;
GO

/* ==========================================
   SQL SERVER VIEWS - COMPLETE PRACTICE
   ========================================== */

-- 1. BASIC VIEW: Display all employees

CREATE OR ALTER VIEW vw_Employees
AS
SELECT *
FROM Employees;
GO

SELECT * FROM vw_Employees;
GO


-- 2. HIGH SALARY EMPLOYEES: Salary > 50000

CREATE OR ALTER VIEW vw_HighSalaryEmployees
AS
SELECT EmpID, EmpName, Salary
FROM Employees
WHERE Salary > 50000;
GO

SELECT * FROM vw_HighSalaryEmployees;
GO


-- 3. IT DEPARTMENT EMPLOYEES

CREATE OR ALTER VIEW vw_ITEmployees
AS
SELECT EmpID, EmpName, Salary
FROM Employees
WHERE Department = 'IT';
GO

SELECT * FROM vw_ITEmployees;
GO


-- 4. ALTER VIEW: Salary > 60000

ALTER VIEW vw_HighSalaryEmployees
AS
SELECT EmpID, EmpName, Salary
FROM Employees
WHERE Salary > 60000;
GO

SELECT * FROM vw_HighSalaryEmployees;
GO


-- 5. DROP VIEW EXAMPLE
-- Execute separately only when you want to delete this view.

-- DROP VIEW vw_ITEmployees;


-- 6. EMPLOYEE DETAILS WITH ANNUAL SALARY

CREATE OR ALTER VIEW vw_EmployeeDetails
AS
SELECT
    EmpID,
    EmpName,
    Department,
    Salary,
    Salary * 12 AS AnnualSalary
FROM Employees;
GO

SELECT * FROM vw_EmployeeDetails;
GO


-- 7. PUNE EMPLOYEES

CREATE OR ALTER VIEW vw_PuneEmployees
AS
SELECT
    EmpID,
    EmpName,
    Department,
    Salary,
    City
FROM Employees
WHERE City = 'Pune';
GO

SELECT * FROM vw_PuneEmployees;
GO


-- 8. IT EMPLOYEES WITH SALARY > 60000

CREATE OR ALTER VIEW vw_IT_HighSalary
AS
SELECT
    EmpID,
    EmpName,
    Department,
    Salary
FROM Employees
WHERE Department = 'IT'
AND Salary > 60000;
GO

SELECT * FROM vw_IT_HighSalary;
GO


-- 9. EMPLOYEE SALARY CATEGORY USING CASE

CREATE OR ALTER VIEW vw_EmployeeSalaryCategory
AS
SELECT
    EmpID,
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 60000 THEN 'High'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;
GO

SELECT * FROM vw_EmployeeSalaryCategory;
GO


-- 10. ANNUAL SALARY VIEW

CREATE OR ALTER VIEW vw_AnnualSalary
AS
SELECT
    EmpID,
    EmpName,
    Salary,
    Salary * 12 AS AnnualSalary
FROM Employees;
GO

SELECT * FROM vw_AnnualSalary;
GO


-- 11. IT EMPLOYEES FROM PUNE

CREATE OR ALTER VIEW vw_IT_PuneEmployees
AS
SELECT
    EmpID,
    EmpName,
    City
FROM Employees
WHERE Department = 'IT'
AND City = 'Pune';
GO

SELECT * FROM vw_IT_PuneEmployees;
GO


-- 12. SALARY GRADE USING MULTIPLE CASE CONDITIONS

CREATE OR ALTER VIEW vw_SalaryGrade
AS
SELECT
    EmpID,
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 80000 THEN 'Excellent'
        WHEN Salary >= 50000 THEN 'Good'
        ELSE 'Average'
    END AS SalaryGrade
FROM Employees;
GO

SELECT * FROM vw_SalaryGrade;
GO


-- ==========================================
-- VIEW DEFINITION AND INFORMATION
-- ==========================================

-- Check view definition
EXEC sp_helptext 'vw_SalaryGrade';
GO

-- Check view information
EXEC sp_help 'vw_SalaryGrade';
GO

-- ==========================================
-- END OF PRACTICE
-- ==========================================
