USE master;
GO
-- Needed for transaction log backups and point-in-time recovery
ALTER DATABASE NexusCare SET RECOVERY FULL;
GO

-- 1. Full backup (this must come first)
BACKUP DATABASE NexusCare
TO DISK = N'D:\SQLBackups\NexusCare_FULL.bak'
WITH COMPRESSION, CHECKSUM, STATS = 10, NAME = 'NexusCare Full';

-- 2. Make a small change so the next backups have something to capture
UPDATE NexusCare.dbo.Locations SET City = City WHERE LocationID = 1;
INSERT NexusCare.dbo.Locations VALUES (21, 'Test Clinic 21', 'Clinic', 'Nagpur');

-- 3. Differential backup (changes since the full backup)
BACKUP DATABASE NexusCare
TO DISK = N'D:\SQLBackups\NexusCare_DIFF.bak'
WITH DIFFERENTIAL, COMPRESSION, CHECKSUM, STATS = 10;

-- 4. Transaction log backup
BACKUP LOG NexusCare
TO DISK = N'D:\SQLBackups\NexusCare_LOG.trn'
WITH COMPRESSION, CHECKSUM, STATS = 10;
GO

-- 5. Verify the backup files are readable
RESTORE VERIFYONLY FROM DISK = N'D:\SQLBackups\NexusCare_FULL.bak' WITH CHECKSUM;
GO