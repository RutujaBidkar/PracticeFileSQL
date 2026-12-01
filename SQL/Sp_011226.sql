USE Practices
SELECT * FROM Employee
Create a stored procedure to transfer an employee from one department to another using a transaction.
CREATE OR ALTER PROCEDURE SP_TransferEmployee
    @EmpNo INT,
    @OldDeptNo INT,
    @NewDeptNo INT
AS
BEGIN
    BEGIN TRY

        BEGIN TRANSACTION;

        -- Check whether employee exists
        IF NOT EXISTS
        (
            SELECT 1
            FROM Employee
            WHERE EmpNo = @EmpNo
        )
        BEGIN
            THROW 50001, 'Employee does not exist', 1;
        END;

        -- Check whether employee belongs to old department
        IF NOT EXISTS
        (
            SELECT 1
            FROM Employee
            WHERE EmpNo = @EmpNo
              AND DeptNo = @OldDeptNo
        )
        BEGIN
            THROW 50002, 'Employee does not belong to the specified department', 1;
        END;

        -- Check whether new department exists
        IF NOT EXISTS
        (
            SELECT 1
            FROM Department
            WHERE DeptNo = @NewDeptNo
        )
        BEGIN
            THROW 50003, 'New department does not exist', 1;
        END;

        -- Update employee department
        UPDATE Employee
        SET DeptNo = @NewDeptNo
        WHERE EmpNo = @EmpNo;

        COMMIT TRANSACTION;

        PRINT 'Employee transferred successfully';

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

EXEC SP_TransferEmployee
    @EmpNo = 7369,
    @OldDeptNo = 10,
    @NewDeptNo = 20;


--Create a stored procedure to retrieve employees who earn more than their department's average salary.
CREATE OR ALTER PROCEDURE SP_EmployeeAboveDeptAverage
AS
BEGIN

    SELECT
        EmpNo,
        EmpName,
        EmpJob,
        EmpSalary,
        DepNo
    FROM Employee E
    WHERE EmpSalary >
    (
        SELECT AVG(E2.EmpSalary)
        FROM Employee E2
        WHERE E2.DepNo = E.DepNo
    );

END;
GO

EXEC SP_EmployeeAboveDeptAverage;

--Create a stored procedure to generate a monthly employee salary report using a date parameter.
CREATE OR ALTER PROCEDURE SP_MonthlySalaryReport
    @ReportDate DATE
AS
BEGIN

    DECLARE @StartDate DATE;
    DECLARE @EndDate DATE;

    SET @StartDate = DATEFROMPARTS(
        YEAR(@ReportDate),
        MONTH(@ReportDate),
        1
    );

    SET @EndDate = DATEADD(MONTH, 1, @StartDate);

    SELECT
        EmpNo,
        EmpName,
        EmpJob,
        EmpSalary,
        EmpHireDate,
        DepNo
    FROM Employee
    WHERE EmpHireDate >= @StartDate
      AND EmpHireDate < @EndDate;

END;
GO

EXEC SP_MonthlySalaryReport '1981-05-15';