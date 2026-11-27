use Practices

CREATE TABLE Employees
(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    City VARCHAR(50)
);

INSERT INTO Employees
VALUES
(1, 'Rahul', 'IT', 45000, '2022-01-15', 'Pune'),
(2, 'Priya', 'HR', 35000, '2021-05-20', 'Mumbai'),
(3, 'Amit', 'IT', 60000, '2020-03-10', 'Pune'),
(4, 'Sneha', 'Finance', 50000, '2023-07-01', 'Nashik'),
(5, 'Neha', 'IT', 55000, '2022-11-25', 'Mumbai'),
(6, 'Karan', 'HR', 40000, '2019-08-15', 'Pune'),
(7, 'Pooja', 'Finance', 65000, '2018-04-12', 'Mumbai'),
(8, 'Rohit', 'IT', 70000, '2021-09-18', 'Nashik');

SELECT
    EmpName,
    UPPER(EmpName) AS UpperName,
    LOWER(EmpName) AS LowerName,
    LEN(EmpName) AS NameLength,
    SUBSTRING(EmpName, 1, 3) AS FirstThreeLetters
FROM Employees;

SELECT
    EmpName,
    Salary,
    ROUND(Salary * 1.10, 2) AS IncrementedSalary,
    CEILING(Salary / 1000.0) AS RoundedUp,
    FLOOR(Salary / 1000.0) AS RoundedDown,
    ABS(Salary - 50000) AS SalaryDifference
FROM Employees;

SELECT
    EmpName,
    JoiningDate,
    YEAR(JoiningDate) AS JoiningYear,
    MONTH(JoiningDate) AS JoiningMonth,
    DAY(JoiningDate) AS JoiningDay,
    DATEDIFF(YEAR, JoiningDate, GETDATE()) AS ExperienceYears
FROM Employees;

SELECT
    EmpName,
    ISNULL(City, 'Unknown') AS EmployeeCity,
    COALESCE(City, Department, 'Not Available') AS Location
FROM Employees;

--Display employee names in uppercase and lowercase.
SELECT
      EmpName,
      UPPER(Empname) AS UpperName,
      LOWER(Empname) AS LowerName
FROM Employees;


--Display the first three characters of every employee name.
SELECT 
      EmpName,
      SUBSTRING(EmpName, 1,3) AS FristThreeChar
From Employees;

--Calculate a 15% salary increment for every employee.
SELECT 
      Salary,
      ROUND (Salary * 1.15,2) AS IncrementSalary
FROM Employees

--Find employees who joined in 2022.
SELECT
     EmpName,
     JoiningDate,
     YEAR(JoiningDate) AS JoiningDate
FROM Employees
WHERE YEAR(JoiningDate) = 2022;

--calculate the number of months each employee has worked.
SELECT 
      EmpName,
      JoiningDate,
      DATEDIFF(MONTH, JoiningDate, GetDate())AS DiffMonth
FROM Employees

--Display employee names and the length of each name.

SELECT 
      EmpName,
      LEN(EmpName) As Lenth
FROM Employees

--Display employees whose salary is greater than the average salary
SELECT 
      EmpName,
      Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees)


--Find employees whose salary is than ₹40,000.
SELECT 
      EmpName,
      Salary
FROM Employees 
WHERE Salary > 40000;

--Find employees whose salary greater than ₹40,000.
SELECT 
      EmpName,
      Salary
FROM Employees
WHERE Salary < 40000;

--Find employees whose salary is equal to the highest salary
SELECT 
      EmpName,
      Salary
FROM Employees
WHERE Salary = ( SELECT MAX(Salary) FROM Employees)

--Find employees who joined after 2021.
SELECT 
      EmpName,
      YEAR(JoiningDate)
FROM Employees
WHERE YEAR(JoiningDate) > 2021;

--Find employees who belong to the IT department.
SELECT 
      EmpName,
      Department
FROM Employees
WHERE Department ='IT';

--Find the average salary department-wise
SELECT 
      Department,
      AVG(Salary)
FROM Employees
GROUP BY Department

--Find departments having more than 2 employees.
SELECT 
      COUNT(EmpName),
      Department
FROM Employees
GROUP BY Department 
HAVING COUNT(EmpName) > 2;

--Find departments where the maximum salary is greater than ₹60,000.
SELECT 
      MAX(Salary),
      Department
FROM Employees
GROUP BY Department
HAVING MAX(Salary) > 60000;

--Find departments where the minimum salary is greater than ₹35,000.
SELECT 
      MIN(Salary),
      Department
FROM Employees
GROUP BY Department
HAVING MIN(Salary) > 35000;

--Display departments whose average salary is greater than ₹45,000.
SELECT 
      AVG(Salary),
      Department
FROM Employees
GROUP BY Department
HAVING AVG(Salary)  > 45000

--Find the second-highest salary.
SELECT
    EmpID,
    EmpName,
    Salary
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);
--Find employees earning the highest salary.
SELECT
    E.EmpName,
    E.Department,
    E.Salary
FROM Employees E
WHERE E.Salary > (
    SELECT AVG(E2.Salary)
    FROM Employees E2
    WHERE E2.Department = E.Department
);
--Find employees earning more than their department's average salary.
SELECT 
      EmpName,
      Department,
      Salary
FROM Employees WHERE Salary > ( SELECT AVG(Salary) FROM Employees)

--Find employees earning the same salary as Rahul.
SELECT
    EmpID,
    EmpName,
    Salary
FROM Employees
WHERE Salary = (
    SELECT Salary
    FROM Employees
    WHERE EmpName = 'Rahul'
);

--Find the department having the highest number of employees.
SELECT TOP 1
    Department,
    COUNT(EmpID) AS TotalEmployees
FROM Employees
GROUP BY Department
ORDER BY COUNT(EmpID) DESC;


