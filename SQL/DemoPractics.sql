use Practical
Select * From Customer

SELECT * 
FROM Customer 
WHERE len(Name) = (Select Top 1 Len(Name) From Customer Where Len(Name) = 5)


Select * from 
Customer 
WHERE len(Name) = 5