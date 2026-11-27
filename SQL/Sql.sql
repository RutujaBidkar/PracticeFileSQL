--1.Return Customer_id,And Name for customers with no order records 
SELECT Cust.Customer,
       Cust.Name
       FROM Customers Cust
       LEFT JOIN Orders o
       ON Cust.CustomerID = O.CustomerID

----2.Second Highest salary Per department 
WITH r AS (
           SELECT *, DENSE_RANK()
           Over(Partition by Department 
           Order By Salary DESC 
             AS 2ndRank FROM Employee Emp
             )

           SELECT Dept_Id,Emp_ID,Name,Salary
           From 2ndRank
           WHERE 2ndRank = 2;
           
--3.Duplicate Customer Emails 
WITH x AS(
         SELECT Customer_id,Email,
         Row_Number() OVER (Partition By LOWER(Email) ORDER BY Updated_at DESC, Customer_Id DESC ) rn
         FROM Customers 
         WHERE Email IS NOT NULL
         )
         SELECT Customer_id, Email
         FROM x
         WHERE rn > 1;

