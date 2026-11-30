Use Practices

SELECT * FROM Employees
SELECT * FROM Employee
SELECT * FROM Department


--Create a stored procedure to calculate the total salary of a particular department.
CREATE OR ALTER PROCEDURE Sp_totalSalarybyDept
    @DepNo INT
AS
BEGIN
    SELECT
        DeptNO,
        SUM(EmpSalary) AS TotalSalary
    FROM Employee
    WHERE DeptNo = @DepNo
    GROUP BY DeptNo;
END;
GO

EXEC Sp_totalSalarybyDept 20;


--Create a stored procedure to return the total number of employees using an OUTPUT parameter
CREATE PROCEDURE SP_EmployeeDetails
    @TotalEmployees INT OUTPUT,
    @AverageSalary DECIMAL(10,2) OUTPUT
AS
BEGIN
    SELECT
        @TotalEmployees = COUNT(*),
        @AverageSalary = AVG(EmpSalary)
    FROM Employee;
END;
GO

DECLARE @Total INT,
        @AvgSalary DECIMAL(10,2);

EXEC SP_EmployeeDetails
    @TotalEmployees = @Total OUTPUT,
    @AverageSalary = @AvgSalary OUTPUT;

SELECT @Total AS TotalEmployees,
       @AvgSalary AS AverageSalary;

--Create a stored procedure to retrieve the second-highest salary.
CREATE PROCEDURE Sp_SecondHighestSalary
AS
BEGIN
SELECT MAX(EmpSalary) AS SeecondHighestSalary
FROM Employee 
WHERE EmpSalary < (SELECT MAX(EmpSalary) FROM Employee)
END
GO

Exec Sp_SecondHighestSalary;

--Create a stored procedure to retrieve the top N highest-paid employees using a parameter.
CREATE PROCEDURE SP_HighestPaidEmp
@Rank INT
AS
BEGIN
SELECT TOP (@Rank) *
FROM Employee
ORDER BY EmpSalary DESC
END
GO

EXEC SP_HighestPaidEmp 2

--Create a stored procedure to check whether an employee exists before inserting a new record.
CREATE OR ALTER PROCEDURE SP_CheckEmployee
    @EmpNo INT,
    @EmpName VARCHAR(50),
    @EmpJob VARCHAR(50),
    @EmpSalary INT
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM Employee
        WHERE EmpNo = @EmpNo
    )
    BEGIN
        PRINT 'Employee already exists';
    END
    ELSE
    BEGIN
        INSERT INTO Employee
        (EmpNo, EmpName, EmpJob, EmpSalary)
        VALUES
        (@EmpNo, @EmpName, @EmpJob, @EmpSalary);

        PRINT 'Employee inserted successfully';
    END
END;
GO 

EXEC SP_CheckEmployee
    8001,
    'Rutuja',
    'Developer',
    45000;

--Create a stored procedure to increase employee salaries by a given percentage.
CREATE OR ALTER PROCEDURE Sp_SalaryIncreasebyPercentage
    @Percentage DECIMAL(5,2)
AS
BEGIN
    UPDATE Employee
    SET EmpSalary = EmpSalary + (EmpSalary * @Percentage / 100.0);

    SELECT *
    FROM Employee;
END;
GO

EXEC Sp_SalaryIncreasebyPercentage 15;

--Create a stored procedure to retrieve employees whose names start with a given character.
CREATE PROCEDURE SP_RetriveNameByStartingChar
@Char Varchar(50)
AS
BEGIN
SELECT * FROM Employee
WHERE EmpName LIKe @Char + '%' ;
END
GO

EXEC SP_RetriveNameByStartingChar 's'

--Create a stored procedure to insert employee records using a transaction
CREATE OR ALTER PROCEDURE Sp_insertEmpDetailsByUsingTransaction
    @EmpNo INT,
    @EmpName VARCHAR(50),
    @EmpJob VARCHAR(50),
    @EmpMgr INT,
    @EmpHireDate DATE,
    @EmpSalary INT,
    @EmpComm INT,
    @DeptNo INT
AS
BEGIN
    BEGIN TRY

        BEGIN TRANSACTION;

        INSERT INTO Employee
        VALUES
        (
            @EmpNo,
            @EmpName,
            @EmpJob,
            @EmpMgr,
            @EmpHireDate,
            @EmpSalary,
            @EmpComm,
            @DeptNo
        );

        COMMIT TRANSACTION;

        PRINT 'Employee inserted successfully';

        SELECT *
        FROM Employee
        WHERE EmpNo = @EmpNo;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT ERROR_MESSAGE();

    END CATCH
END;
GO

EXEC Sp_insertEmpDetailsByUsingTransaction
    8005,
    'Rutuja',
    'Developer',
    7783,
    '2026-11-30',
    45000,
    500,
    40;

--Create a stored procedure with TRY...CATCH error handling.
CREATE OR ALTER PROCEDURE SP_GetEmployeeDetails
    @EmpNo INT
AS
BEGIN
    BEGIN TRY

        SELECT *
        FROM Employee
        WHERE EmpNo = @EmpNo;

        IF @@ROWCOUNT = 0
        BEGIN
            PRINT 'Employee not found';
        END

    END TRY

    BEGIN CATCH

        PRINT 'An error occurred';

        SELECT
            ERROR_NUMBER() AS ErrorNumber,
            ERROR_MESSAGE() AS ErrorMessage,
            ERROR_LINE() AS ErrorLine,
            ERROR_PROCEDURE() AS ErrorProcedure;

    END CATCH
END;
GO
