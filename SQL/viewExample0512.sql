Use Practices

Select * FROM Employee

CREATE VIEW dbo.vw_DepartmentSalarySummary
WITH SCHEMABINDING
AS
SELECT
    Department,
    COUNT_BIG(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary
FROM dbo.Employees
GROUP BY Department;
GO

CREATE UNIQUE CLUSTERED INDEX IX_DepartmentSalarySummary
ON dbo.vw_DepartmentSalarySummary (Department);
GO

SELECT *
FROM dbo.vw_DepartmentSalarySummary;

--Examp
CREATE VIEW dbo.vw_EmployeeDetails
WITH SCHEMABINDING 
AS
SELECT 
EmpNo,
EmpName,
EmpSalary
FROM dbo.Employee;

SELECT * FROM dbo.vw_EmployeeDetails

CREATE VIEW dbo.vw_EmployeeSalary
WITH SCHEMABINDING
AS
SELECT EmpID, Salary
FROM dbo.Employees;

select * from dbo.vw_EmployeeSalary


USE Practices;
GO

-- STEP 1: CREATE INDEXED VIEW
CREATE OR ALTER VIEW dbo.vw_DepartmentSalary
WITH SCHEMABINDING
AS
SELECT
    Department,
    COUNT_BIG(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary
FROM dbo.Employees
GROUP BY Department;
GO

-- STEP 2: CREATE UNIQUE CLUSTERED INDEX
CREATE UNIQUE CLUSTERED INDEX IX_DepartmentSalary
ON dbo.vw_DepartmentSalary (Department);
GO

-- STEP 3: DISPLAY STORED RESULTS
SELECT *
FROM dbo.vw_DepartmentSalary;
GO


USE Practices;
GO

-- EXAMPLE 1: Department-wise Employee Count
CREATE VIEW dbo.vw_DepartmentEmployeeCount
WITH SCHEMABINDING
AS
SELECT
    Department,
    COUNT_BIG(*) AS TotalEmployees
FROM dbo.Employees
GROUP BY Department;
GO

CREATE UNIQUE CLUSTERED INDEX IX_DepartmentEmployeeCount
ON dbo.vw_DepartmentEmployeeCount (Department);
GO


-- EXAMPLE 2: Department-wise Total Salary
CREATE VIEW dbo.vw_DepartmentTotalSalary
WITH SCHEMABINDING
AS
SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM dbo.Employees
GROUP BY Department;
GO

CREATE UNIQUE CLUSTERED INDEX IX_DepartmentTotalSalary
ON dbo.vw_DepartmentTotalSalary (Department);
GO


-- EXAMPLE 3: Department-wise Average Salary
CREATE VIEW dbo.vw_DepartmentAverageSalary
WITH SCHEMABINDING
AS
SELECT
    Department,
    COUNT_BIG(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary
FROM dbo.Employees
GROUP BY Department;
GO

CREATE UNIQUE CLUSTERED INDEX IX_DepartmentAverageSalary
ON dbo.vw_DepartmentAverageSalary (Department);
GO

-- Retrieve average using SUM / COUNT_BIG
SELECT
    Department,
    TotalSalary * 1.0 / TotalEmployees AS AverageSalary
FROM dbo.vw_DepartmentAverageSalary;
GO


-- EXAMPLE 4: City-wise Employee Count
CREATE VIEW dbo.vw_CityEmployeeCount
WITH SCHEMABINDING
AS
SELECT
    City,
    COUNT_BIG(*) AS TotalEmployees
FROM dbo.Employees
GROUP BY City;
GO

CREATE UNIQUE CLUSTERED INDEX IX_CityEmployeeCount
ON dbo.vw_CityEmployeeCount (City);
GO


-- EXAMPLE 5: Department-wise Minimum and Maximum Salary
CREATE VIEW dbo.vw_DepartmentSalaryRange
WITH SCHEMABINDING
AS
SELECT
    Department,
    COUNT_BIG(*) AS TotalEmployees,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM dbo.Employees
GROUP BY Department;
GO

CREATE UNIQUE CLUSTERED INDEX IX_DepartmentSalaryRange
ON dbo.vw_DepartmentSalaryRange (Department);
GO


-- VIEW ALL FIVE RESULTS
SELECT * FROM dbo.vw_DepartmentEmployeeCount;
SELECT * FROM dbo.vw_DepartmentTotalSalary;
SELECT * FROM dbo.vw_DepartmentAverageSalary;
SELECT * FROM dbo.vw_CityEmployeeCount;
SELECT * FROM dbo.vw_DepartmentSalaryRange;
GO
