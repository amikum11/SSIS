USE ACTIVATION;
GO
BACKUP DATABASE ACTIVATION
TO DISK = 'D:\Backup_Data\ACTIVATION.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of ACTIVATION';
GO

USE ADJUSTMENT;
GO
BACKUP DATABASE ADJUSTMENT
TO DISK = 'D:\Backup_Data\ADJUSTMENT.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of ADJUSTMENT';
GO


USE ALC;
GO
BACKUP DATABASE ALC
TO DISK = 'D:\Backup_Data\ALC.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of ALC';
GO

USE OBRM;
GO
BACKUP DATABASE OBRM
TO DISK = 'D:\Backup_Data\OBRM.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of OBRM';
GO

USE TRANS;
GO
BACKUP DATABASE TRANS
TO DISK = 'D:\Backup_Data\TRANS.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of TRANS';
GO

USE PBI;
GO
BACKUP DATABASE PBI
TO DISK = 'D:\Backup_Data\PBI.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of PBI';
GO

USE BILLING;
GO
BACKUP DATABASE BILLING
TO DISK = 'D:\Backup_Data\BILLING.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of BILLING';
GO

USE CISCO;
GO
BACKUP DATABASE CISCO
TO DISK = 'D:\Backup_Data\CISCO.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of CISCO';
GO

USE COLLECTION;
GO
BACKUP DATABASE COLLECTION
TO DISK = 'D:\Backup_Data\COLLECTION.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of COLLECTION';
GO

USE EDW;
GO
BACKUP DATABASE EDW
TO DISK = 'D:\Backup_Data\EDW.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of EDW';
GO

USE FN_MIS;
GO
BACKUP DATABASE FN_MIS
TO DISK = 'D:\Backup_Data\FN_MIS.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of FN_MIS';
GO

USE SK_DATABASE;
GO
BACKUP DATABASE SK_DATABASE
TO DISK = 'D:\Backup_Data\SK_DATABASE.bak'
   WITH FORMAT,
      MEDIANAME = 'SQLServerBackups',
      NAME = 'Full Backup of SK_DATABASE';
GO;
