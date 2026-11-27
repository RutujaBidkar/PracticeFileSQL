CREATE DATABASE Practices

USE Practices

CREATE TABLE Department
( DeptNo INT PRIMARY KEY ,
  DeptName VARCHAR(50),
  DeptLocation VARCHAR(50), 
  );

  CREATE TABLE Employee
  ( EmpNo INT PRIMARY KEY,
    EmpName VARCHAR(50),
    EmpJob VARCHAR(50),
    EmpMer INT NULL,
    EmpHireDate DATE,
    EmpSalary Int,
    EmpComm DECIMAL (10,2) NULL,
    DeptNO INT ,
    );

INSERT INTO Employee
VALUES
(7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20),

(7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30),

(7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30),

(7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20),

(7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30),

(7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30),

(7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10),

(7788, 'SCOTT', 'ANALYST', 7566, '1982-12-09', 3000, NULL, 20),

(7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, 10),

(7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30),

(7876, 'ADAMS', 'CLERK', 7788, '1983-01-12', 1100, NULL, 20),

(7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30),

(7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20),

(7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);


INSERT INTO Department
VALUES
( 10,'ACCOUNTING', 'NEW YORK'),
(20, 'RESEARCH', 'DALLAS'),
(30, 'SALES', 'CHICAGO'),
(40, 'OPERATIONS', 'BOSTON');

-- Dispaly Emp Table data
SELECT * FROM Employee

--Display Unique jobs 
SELECT DISTINCT EmpJob FROM Employee

--List the EmpSalary in Ascending 
SELECT * FROM Employee ORDER BY EmpSalary ASC;

--list the details EMP in asc order of the Deptno and desc of Jobs 
SELECT * FROM Employee ORDER BY DeptNo ASC, EmpJob Desc;

--Display All the unique job groups in desc order
SELECT DISTINCT EmpJob FROM Employee

--Display All the details of the 'Mgrs'
SELECT * FROM Employee WHERE EmpNo IN( SELECT EmpMer FROM Employee)

--Display All EMployee Joined Before 1981
SELECT * FROM Employee WHERE EmpHireDate < ('01-Jan-81')

--Display the list of Employee Num, Name, Salary In ASc order
SELECT EmpNO, EmpName, EmpSalary, EmpSalary/30, 12* EmpSalary FROM Employee ORDER BY EmpSalary ASC;

--Display the Empno, Ename, job, Hiredate, Exp of all Mgrs.
SELECT EmpNo, EmpName, EmpJob, EmpHireDate WHERE Employee IN ( SELECT EmpMer FROM Employee)

--List the Empno, Ename, Sal, Exp of all emps working for Mgr 7369.
SELECT EmpNo, EmpName, EmpSalary 
FROM Employee
WHERE EmpMer= 7369

--Display all the details of the emps whose Comm. Is more than their Sal.
SELECT * FROM Employee WHERE EmpComm > EmpSalary;

--List the emps along with their Exp and Daily Sal is more than Rs.100.
SELECT * FROM Employee WHERE (EmpSalary/30) > 100;

 --List the emps who are either ‘CLERK’ or ‘ANALYST’ in the Desc order
 SELECT * FROM Employee WHERE EmpJob In ('CLERK','ANALYST')

 --List the emps who joined on 1-MAY-81,3-DEC-81,17-DEC-81,19-JAN80 in asc order of seniority.
 SELECT * FROM Employee WHERE EmpHireDate IN( ' 1-May-1981','3-Dec-1981','17-Dec-1981','19-Jan-1980')

--List the emp who are working for the Deptno 10 or20
SELECT * FROM Employee WHERE DeptNO IN( '10','20')

