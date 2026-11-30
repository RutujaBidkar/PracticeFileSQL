USE Practices
SELECT * FROM Employee
SELECT * FROM Department
SELECT * FROM Employees

--Find the second highest salary from Employee table
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
SELECT MAX(Salary) 
FROM Employees);

--FIND Duplicate records In a table
SELECT COUNT(EmpName) AS DuplicateName
FROM Employees
GROUP BY EmpName
HAVING COUNT(EmpName)> 1;

--Retrive Employees Who earn more than their manager
SELECT e.Name AS EmpployeeName, e.salary, 
m.Name, m.Salary AS ManagerSalary
FROM Employees e
JOIN Manager m 
ON 
e.Manager_ID = m.ID
WHERE e.salary > m.salary;

--Count Employees in each department having more than 3 Employees
SELECT COUNT(Department), Department
FROM Employees 
GROUP BY Department
HAVING COUNT(Department) > 3;

--Find Employees Who joined in the last 6 month
SELECT *
FROM Employees
WHERE JoiningDate >= DATEADD(MONTH, -6, GETDATE());

--Get Department with no employees
SELECT d.DeptName
FROM Department d
Left JOIN Employee e on
e.DeptNO =d.DeptNo
WHERE e.EmpNo IS NULL;

--Write a query to find the median salary
SELECT DISTINCT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY Salary)
    OVER () AS Median_Salary
FROM Employees;

--