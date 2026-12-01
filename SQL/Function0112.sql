USE Practices

SELECT * FROM Employee

--Create a scalar function to calculate annual salary from monthly salary.
CREATE FUNCTION dbo.funAnnualSalaryToMonthlySalary
(
@MonthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
RETURN ( @MonthlySalary *12)
END;
GO

SELECT dbo.funAnnualSalaryToMonthlySalary (30000) AS AnnualSalary

--Create a function to calculate employee experience using JoiningDate
CREATE OR ALTER FUNCTION dbo.funCalculateExperience
(
    @JoiningDate DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @Experience INT;

    SET @Experience = DATEDIFF(YEAR, @JoiningDate, GETDATE());

    -- Adjust if the anniversary has not yet occurred this year
    IF DATEADD(YEAR, @Experience, @JoiningDate) > GETDATE()
    BEGIN
        SET @Experience = @Experience - 1;
    END;

    RETURN @Experience;
END;
GO

SELECT
    EmpName,
    EmpHireDate,
    dbo.funCalculateExperience(EmpHireDate) AS ExperienceInYears
FROM Employee;

-- Starting From Basic
CREATE FUNCTION dbo.Addfunction
(
@Firstdigit INT,
@Seconddigit INT
)
RETURNS INT
AS
BEGIN
RETURN (  @Firstdigit + @Seconddigit)
END
GO

SELECT dbo.Addfunction (15,20) AS Result;

--Create a scalar function to calculate the square of a given number.
CREATE FUNCTION dbo.functionSquare
(
@digit INT
)
RETURNS INT
AS
BEGIN 
RETURN ( @digit * @digit);
END

Select dbo.functionSquare (5) AS Result;

--Create a scalar function to check whether a given number is even or odd.

CREATE FUNCTION dbo.funCheckEvenOrODD
(
@digit INT
)
RETURNS VARCHAR(10) 
AS
BEGIN 
     IF
       @digit%2=0
       RETURN 'EVEN';
     ELSE 
        RETURN 'OLD';

END;

CREATE OR ALTER FUNCTION dbo.funCheckEvenOrOdd
(
    @digit INT
)
RETURNS VARCHAR(10)
AS
BEGIN
    RETURN
        CASE
            WHEN @digit % 2 = 0 THEN 'EVEN'
            ELSE 'ODD'
        END;
END;
GO

SELECT dbo.funCheckEvenOrOdd(10) AS Result;
SELECT dbo.funCheckEvenOrOdd(7) AS Result;


--Create a scalar function to find the maximum of two numbers.
CREATE OR ALTER FUNCTION dbo.funFindMax
(
    @FirstDigit INT,
    @SecondDigit INT
)
RETURNS INT
AS
BEGIN
    RETURN
        CASE
            WHEN @FirstDigit > @SecondDigit THEN @FirstDigit
            WHEN @SecondDigit > @FirstDigit THEN @SecondDigit
            ELSE @FirstDigit
        END;
END;
GO

SELECT dbo.funFindMax(25, 40) AS MaximumNumber;
SELECT dbo.funFindMax(50, 20) AS MaximumNumber;
SELECT dbo.funFindMax(30, 30) AS MaximumNumber;


--Create a scalar function to calculate the simple interest.
CREATE FUNCTION dbo.simpleInterst
(
@Principal Decimal(12,2),
@RATE DECIMAL(5,2),
@TIME INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN 
RETURN 
       (@Principal * @Rate * @Time) / 100.0;
END
GO

SELECT dbo.simpleInterst(10000,5,2) AS SimpleInterest;

--Create a scalar function to calculate the discount amount.
CREATE FUNCTION dbo.funPercentagediscount
(
@ProductPrice Decimal(12,2),
@percent DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN 
RETURN 
       ( @ProductPrice * @Percent ) / 100;
END
GO

SELECT dbo.funPercentagediscount(5000, 10) AS Discount;