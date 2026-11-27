--Creating database
CREATE DATABASE Transactions;

use Transactions

--Creating tables 
CREATE TABLE SalesPlaces
( SpId INT IDENTITY(0,1) PRIMARY KEY,
  Country VARCHAR(50),
  City VARCHAR(50),
 );

 CREATE TABLE Customers
 (
   CustId INT IDENTITY(0,1) PRIMARY KEY,
   Name VARCHAR(35)
 );

 CREATE TABLE Salesmen
 (
   SalesmanID INT IDENTITY(0,1) PRIMARY KEY,
   Name VARCHAR(35),
   BossId INT,
   );

 CREATE TABLE Cars
 (
 CarId INT IDENTITY(0,1) PRIMARY KEY,
 Car VARCHAR(50),
 Model VARCHAR(50)
 );

 CREATE TABLE PaymentMethod
 (
 pmID INT IDENTITY(0,1) PRIMARY KEY,
 PaymentMethod VARCHAR(50)
 );

 CREATE TABLE NewOrUSed
 (
 nouID INT IDENTITY(0,1) PRIMARY KEY,
 NewOrUsed VARCHAR(50)
 );

 CREATE TABLE SalesDate
 (
 SalesDate DATETIME PRIMARY KEY
 );

 CREATE TABLE SalesHour
 (
 shID INT IDENTITY(0,1) PRIMARY KEY,
 RangeHour VARCHAR(10),
 HourFrom INT,
 HourTo INT,
 Hour INT
 );

 CREATE TABLE Trasactions_facts_table 
 (
 CarID           INT FOREIGN KEY REFERENCES Cars(CarId),
 CustomerId      INT FOREIGN KEY REFERENCES Customers(CustId),
 SalesmanId      INT FOREIGN KEY REFERENCES Salesmen(SalesmanID),
 SalesPlaceID    INT FOREIGN KEY REFERENCES SalesPlaces(SpID),
 PaymentMethodID INT FOREIGN KEY REFERENCES PaymentMethod(pmID),
 NewOrUsedID     INT FOREIGN KEY REFERENCES NewOrUsed(nouID),
 SalesDateID     DATETIME FOREIGN KEY REFERENCES SalesDate(SalesDate),
 SalesHourID     INT FOREIGN KEY REFERENCES SalesHour(shID),
 Price           MONEY,
 Amount          INT,
 Value           MONEY
 );

 ----Inserting the Values
 INSERT INTO SalesPlaces VALUES ('USA','New York');
 INSERT INTO Customers VALUES ('Alborn Jan');
 INSERT INTO Salesmen VALUES ('Brown Michael',0);
 INSERT INTO Cars VALUES ('Maserati', 'Quattroporte');
 INSERT INTO PaymentMethod VALUES ('Cash');
 INSERT INTO NewOrUSed VALUES ('New');
 INSERT INTO NewOrUSed VALUES ('Used');
 
 INSERT INTO SalesHour VALUES('Unknow', -1,-1,-1);
 INSERT INTO SalesHour VALUES('0-7', 0,7,0);
 INSERT INTO SalesHour VALUES('0-7', 0,7,1);
 INSERT INTO SalesHour VALUES('0-7', 0,7,2);
 INSERT INTO SalesHour VALUES('0-7', 0,7,3);
 INSERT INTO SalesHour VALUES('0-7', 0,7,4);
 INSERT INTO SalesHour VALUES('0-7', 0,7,5);
 INSERT INTO SalesHour VALUES('0-7', 0,7,6);
 INSERT INTO SalesHour VALUES('0-7', 0,7,7);
 INSERT INTO SalesHour VALUES('8-15', 8,15,8);
 INSERT INTO SalesHour VALUES('8-15', 8,15,9);
 INSERT INTO SalesHour VALUES('8-15', 8,15,10);
 INSERT INTO SalesHour VALUES('8-15', 8,15,11);
 INSERT INTO SalesHour VALUES('8-15', 8,15,12);
 INSERT INTO SalesHour VALUES('8-15', 8,15,13);
 INSERT INTO SalesHour VALUES('8-15', 8,15,14);
 INSERT INTO SalesHour VALUES('8-15', 8,15,15);
 INSERT INTO SalesHour VALUES('16-23', 16,23,16);
 INSERT INTO SalesHour VALUES('16-23', 16,23,17);
 INSERT INTO SalesHour VALUES('16-23', 16,23,18);
 INSERT INTO SalesHour VALUES('16-23', 16,23,19);
 INSERT INTO SalesHour VALUES('16-23', 16,23,20);
 INSERT INTO SalesHour VALUES('16-23', 16,23,21);
 INSERT INTO SalesHour VALUES('16-23', 16,23,22);
 INSERT INTO SalesHour VALUES('16-23', 16,23,23);

 DECLARE @i INT,
         @date DATETIME;
SET @i = 1;
SET @date = '20110101'

WHILE @i<= 1461
BEGIN
     INSERT INTO dbo.SalesDate VALUES (@date);

     SET @date = @date +1 ;

     SET @i = @i +1;

END;


SELECT * FROM SalesDate

INSERT INTO Trasactions_facts_table VALUES (0,0,0,0,0,0,'20110101',0,1,1,1);


