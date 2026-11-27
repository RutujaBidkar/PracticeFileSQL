USE master;
GO
RESTORE DATABASE NexusCare_Restore
FROM DISK = N'D:\SQLBackups\NexusCare_FULL.bak'
WITH MOVE 'NexusCare'     TO N'D:\SQLBackups\NexusCare_Restore.mdf',
     MOVE 'NexusCare_log' TO N'D:\SQLBackups\NexusCare_Restore_log.ldf',
     NORECOVERY, STATS = 10;

RESTORE DATABASE NexusCare_Restore
FROM DISK = N'D:\SQLBackups\NexusCare_DIFF.bak'
WITH NORECOVERY;

RESTORE LOG NexusCare_Restore
FROM DISK = N'D:\SQLBackups\NexusCare_LOG.trn'
WITH RECOVERY;
GO

SELECT COUNT(*) AS Patients FROM NexusCare_Restore.dbo.Patients;
SELECT * FROM NexusCare_Restore.dbo.Locations WHERE LocationID = 21;
GO