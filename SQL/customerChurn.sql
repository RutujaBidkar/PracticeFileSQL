CREATE DATABASE CustomerChurnDB;
GO

USE CustomerChurnDB;
GO

Select  * From customer_churn_cleaned

SELECT 
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customer_churn_cleaned'
ORDER BY ORDINAL_POSITION;


--Verfity the actual data 
SELECT TOP 10 *
FROM customer_churn_cleaned;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Churn = 0 THEN 1 ELSE 0 END) AS Retained_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned;


--Churn by Contract Type
SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY Contract
ORDER BY Churn_Rate_Percent DESC;

--Churn by Tenure Group
SELECT
    tenure_group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY tenure_group
ORDER BY Churn_Rate_Percent DESC;

--Churn by Internet Service
SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY InternetService
ORDER BY Churn_Rate_Percent DESC;

--Churn by Payment Method
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY PaymentMethod
ORDER BY Churn_Rate_Percent DESC;

--Churn by Senior Citizen
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY SeniorCitizen
ORDER BY Churn_Rate_Percent DESC;

--High-Risk Customer Segment
SELECT
    high_risk,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY high_risk
ORDER BY Churn_Rate_Percent DESC;

--Churn by Monthly Charges
SELECT
    charges_group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate_Percent
FROM customer_churn_cleaned
GROUP BY charges_group
ORDER BY Churn_Rate_Percent DESC;

USE CustomerChurnDB;
GO

CREATE VIEW vw_CustomerChurnAnalysis
AS
SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    tenure_group,
    Contract,
    InternetService,
    PaymentMethod,
    MonthlyCharges,
    TotalCharges,
    charges_group,
    high_risk,
    Churn
FROM customer_churn_cleaned;
GO

SELECT TOP 10 *
FROM vw_CustomerChurnAnalysis;

