USE Practices

SELECT * FROM Employee
SELECT * FROM Employees

--Create a stored procedure to display all records from the Employees table.
CREATE Procedure SP_Dispaly_Emp
AS
BEGIN
SELECT * FROM 
Employee
END
Go

EXEC SP_Dispaly_Emp;

--Create a stored procedure to retrieve employee details using EmpID.
CREATE PROCEDURE SP_EMPBYID
@EmpNO INT
AS
BEGIN
SELECT * FROM Employee
WHERE EmpNO = @EmpNO
END
GO

EXEC SP_EMPBYID 7369;

--Create a stored procedure to retrieve employees based on Department.
CREATE PROCEDURE SP_Department
@Dept VARCHAR(50)
AS
BEGIN
SELECT * FROM Employee
WHERE EmpJob= @Dept
END
GO

EXEC SP_Department Clerk;

--Create a stored procedure to retrieve employees whose salary is greater than a given amount.
CREATE OR ALTER PROCEDURE SP_SalaryGreaterThanAmount
    @Amount INT = 30000
AS
BEGIN
    SELECT *
    FROM Employee
    WHERE EmpSalary > @Amount;
END;
GO

EXEC SP_SalaryGreaterThanAmount 30000;

--Create a stored procedure to insert a new employee record.
CREATE PROCEDURE SP_InsertRecord
@EmpNo INT,
@EmpName VARCHAR,
@EmpJob VARCHAR,
@EmpMer INT,
@EmpHireDate Date,
@EmpSalary Int,
@EmpComm INt,
@DepNo INT
AS
BEGIN 
INSERT INTO Employee Values(@EmpNo,@EmpName,@EmpJob,@EmpMer,@EmpHireDate,@EmpSalary,@EmpComm,@DepNO)
END
GO

EXEC SP_InsertRecord 7985,'Preeti','Developer',7783,'1981-05-13',8945,450,40;

--Create a stored procedure to update an employee's salary using EmpID.
CREATE OR ALTER PROCEDURE SP_UpdateEmp_Details
    @EmpNO INT,
    @NewSalary INT
AS
BEGIN
    UPDATE Employee
    SET EmpSalary = @NewSalary
    WHERE EmpNo = @EmpNO;

    SELECT *
    FROM Employee
    WHERE EmpNo = @EmpNO;
END;
GO

EXEC SP_UpdateEmp_Details
    @EmpNO = 7369,
    @NewSalary = 25000;

--Create a stored procedure to delete an employee record using EmpID.
CREATE PROCEDURE Sp_DeleteRecordsBYID
@EmpNo INT
AS
BEGIN
DELETE FROM Employee WHERE EmpNo= @EmpNO
END;
GO

EXEC Sp_DeleteRecordsBYID 7985;

--Create a stored procedure to retrieve employees based on City.
CREATE PROCEDURE  SP_RetriveByCity
@City VARCHAR(50)
AS
BEGIN 
SELECT * FROM Employee
WHERE EmpCity = @City
END
GO

EXEC SP_RetriveByCity Pune;

--Create a stored procedure to retrieve employees whose salary is between two given amounts.
CREATE PROCEDURE Sp_EmpSalaryINBetween 
@FirstAmount INT,
@SecondAmount INT
AS
Begin
SELECT * FROM Employee
WHERE EmpSalary Between @FirstAmount AND @SecondAmount
END;
GO

EXEC Sp_EmpSalaryINBetween 5000, 50000

--Create a stored procedure to retrieve employees who joined within a given date range.
CREATE PROCEDURE Sp_HireDate
@FirstDate Date,
@SecondDate Date
AS
BEGIN
SELECT * FROM Employee 
WHERE EmpHireDate BETWEEN @FirstDate AND @SecondDate 
END
GO

EXEC Sp_HireDate 1980-12-17,1981-06-16;

