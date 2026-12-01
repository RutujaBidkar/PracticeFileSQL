USE Practices

SELECT * FROM Employee

--Annual salary from monthly salary.
CREATE Function dbo.CalculateMonthlySalary
( 
@Salary DECIMAL(12,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
RETURN 
      ( @Salary * 12);

END ;

SELECT dbo.CalculateMonthlySalary(50000) AS AnnualSalary;

--Employee experience using JoiningDate.

CREATE FUNCTION dbo.alculateExperience
(
@JoiningDate DATE
)
RETURNS INT
AS
BEGIN
     DECLARE @Experience INT;
     SET @Experience = DATEDIFF(YEAR, @joiningDate, GETDATE());
     IF DATEADD( YEAR, @Experience, @joiningDate ) > GETDATE()
     BEGIN
          SET @Experience = @Experience -1;
      END;
RETURN @Experience;
END;
GO

SELECT dbo.alculateExperience('2025-06-19') AS Experience

--Create a scalar function to calculate employee age using DateOfBirth.

CREATE OR ALTER FUNCTION dbo.funCalculateAge
(
    @DateOfBirth DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @Age INT;

    SET @Age = DATEDIFF(YEAR, @DateOfBirth, GETDATE());

    IF DATEADD(YEAR, @Age, @DateOfBirth) > GETDATE()
    BEGIN
        SET @Age = @Age - 1;
    END;

    RETURN @Age;
END;
GO
 
SELECT dbo.funCalculateAge('2002-12-13') AS EmployeeAge;

CREATE FUNCTION dbo.funcalacteAge
(@BirthDate DATE
)
RETURNS INT
AS
BEGIN
DECLARE @Age INT
SET @Age = DATEDIFF (YEAR, @BirthDate, GETDATE());

IF DATEADD(YEAR, @Age, @BirthDate) > GETDATE()
BEGIN
     SET @Age = @Age -1;
END;
RETURN @Age;
END;
Go

 --Create a scalar function to combine FirstName and LastName.
 CREATE FUNCTION dbo.CombineFristAndSecondName
 (
 @FirstName VARCHAR(50),
 @SecondName VARCHAR(50)
 )
 RETURNS VARCHAR(110)
 AS
 BEGIN
 RETURN 
       CONCAT (@FirstName,' ',@SecondName);

END
GO

SELECT dbo.CombineFristAndSecondName('Rutuja', 'Bidkar') AS FullName;

--Create a scalar function to calculate GST based on the given amount and GST percentage.
CREATE FUNCTION dbo.calculateGST
(
@Amount DECIMAL(12,2),
@GSTPercentage DECIMAL(5,2)
)
RETURNS DECIMAl(12,2)
AS
BEGIN
      DECLARE @GST DECIMAL(12,2)
     SET @GST = (@Amount * @GSTPercentage) /100.0
RETURN
     @GST;
END;

SELECT dbo.calculateGST(10000, 18) AS GSTAmount;

--Create a scalar function to calculate bonus based on employee salary.
CREATE OR ALTER FUNCTION dbo.funCalculateBonus
(
    @Salary DECIMAL(12,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN (@Salary * 10) / 100.0;
END;
GO

SELECT dbo.funCalculateBonus(50000) AS Bonus;

--