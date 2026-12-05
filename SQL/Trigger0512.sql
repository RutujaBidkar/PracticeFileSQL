CREATE DATABASE InsuranceDB;

USE InsuranceDB;

CREATE TABLE InsurancePolicy
(
  PolicyID INT PRIMARY KEY,
  CustomerName VARCHAR(100),
  PolicyType VARCHAR(50),
  Premium DECIMAL(10,2),
  PolicyStatus VARCHAR(20)
  );

  CREATE TABLE PolicyAudit
  (
  AuditID INT IDENTITY(1,1) PRIMARY KEY,
  PolicyID INT,
  ActionType VARCHAR(20),
  OldPremium DECIMAL (10,2),
  NewPremium DECIMAL(10,2),
  ActionDate DATETIME DEFAULT GETDATE()
  );

INSERT INTO InsurancePolicy
VALUES
(101, 'Rahul', 'Health', 15000, 'Active'),
(102, 'Priya', 'Life', 20000, 'Active'),
(103, 'Amit', 'Vehicle', 12000, 'Active');

--First Trigger - AFTER INSERT
CREATE TRIGGER trg_AfterPolicyInsert
ON InsurancePolicy
AFTER INSERT
AS
BEGIN
INSERT INTO PolicyAudit
( PolicyID, ActionType,NewPremium )
SELECT 
PolicyID,
'Insert',
Premium
FROM inserted;
END;

INSERT INTO InsurancePolicy
VALUES (104, 'Sneha', 'Health', 18000, 'Active');

SELECT * FROM PolicyAudit;

CREATE TRIGGER trg_afterpolicyupdate
ON InsurancePolicy
AFTER UPDATE
AS 
BEGIN
     INSERT INTO PolicyAudit
     (
       PolicyID,
       ActionType,
       OldPremium,
       NewPremium
       )
     SELECT
     i.PolicyID,
     'UPDATE',
     d.Premium,
     i.Premium
     FROM inserted i
     INNER JOIN deleted d
     ON i.PolicyID = d.PolicyID;
     END;

UPDATE InsurancePolicy
SET Premium = 18000
WHERE PolicyID = 101;

SELECT * FROM PolicyAudit; 

CREATE TABLE PolicyDeleteAudit
(
 AuditID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT,
 CustomerName VARCHAR(100),
 Premium DECIMAL(10,2),
 DeletedDate DATETIME DEFAULT GETDATE()
 );

 CREATE TRIGGER trg_AfterPolicyDelete
 ON InsurancePolicy
 AFTER DELETE
 AS
 BEGIN
      INSERT INTO PolicyDeleteAudit
      (
      PolicyID,
      CustomerName,
      Premium
      )
      SELECT 
      PolicyID,
      CustomerName,
      Premium 
      FROM deleted;
      END;

DELETE FROM InsurancePolicy
WHERE PolicyID = 102;  

SELECT * FROM PolicyDeleteAudit;

--Premium Update Audit
CREATE TRIGGER trg_PremiumUpdateAudit
ON InsurancePolicy
AFTER UPDATE
AS
BEGIN 
INSERT INTO PolicyAPolicyAudit (
        PolicyID,
        ActionType,
        OldPremium,
        NewPremium
        )
        SELECT 
        i.policyID,
        'UPDATE',
        d.Premium,
        i.Premium
        FROM inserted i
        INNER JOIN deleted d
        ON i.PolicyID = d.PolicyID
        END;

UPDATE InsurancePolicy
SET Premium = 18000
WHERE PolicyID = 101;

SELECT * FROM PolicyAudit;