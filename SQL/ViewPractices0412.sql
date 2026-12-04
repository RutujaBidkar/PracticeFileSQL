
USE Practices;
GO

-- 1. THREE-TABLE INNER JOIN
CREATE OR ALTER VIEW vw_EmployeeCompleteDetails
AS
SELECT
    E.EmpID,
    E.EmpName,
    D.DepartmentName,
    L.City
FROM Employees E
INNER JOIN Department D
    ON E.DeptNo = D.DeptNo
INNER JOIN Location L
    ON D.DeptNo = L.DeptNo;
GO

-- 2. THREE-TABLE LEFT JOIN
CREATE OR ALTER VIEW vw_AllEmployeeCompleteDetails
AS
SELECT
    E.EmpID,
    E.EmpName,
    D.DepartmentName,
    L.City
FROM Employees E
LEFT JOIN Department D
    ON E.DeptNo = D.DeptNo
LEFT JOIN Location L
    ON D.DeptNo = L.DeptNo;
GO

-- 3. THREE-TABLE RIGHT JOIN
CREATE OR ALTER VIEW vw_AllDepartmentEmployeeDetails
AS
SELECT
    E.EmpID,
    E.EmpName,
    D.DepartmentName,
    L.City
FROM Employees E
RIGHT JOIN Department D
    ON E.DeptNo = D.DeptNo
LEFT JOIN Location L
    ON D.DeptNo = L.DeptNo;
GO

-- 4. THREE-TABLE FULL OUTER JOIN
CREATE OR ALTER VIEW vw_FullEmployeeDepartmentDetails
AS
SELECT
    E.EmpID,
    E.EmpName,
    D.DepartmentName,
    L.City
FROM Employees E
FULL OUTER JOIN Department D
    ON E.DeptNo = D.DeptNo
FULL OUTER JOIN Location L
    ON COALESCE(D.DeptNo, E.DeptNo) = L.DeptNo;
GO

-- 5. EXECUTE ALL FOUR VIEWS
SELECT * FROM vw_EmployeeCompleteDetails;
SELECT * FROM vw_AllEmployeeCompleteDetails;
SELECT * FROM vw_AllDepartmentEmployeeDetails;
SELECT * FROM vw_FullEmployeeDepartmentDetails;
GO
