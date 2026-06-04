USE [master]
GO

/****** Object:  StoredProcedure [dbo].[DownloadExtract]    Script Date: 3/4/2025 3:30:57 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE OR ALTER   PROC [dbo].[DownloadExtract]

as
begin

declare @CURRENT_DATE DATE=GETDATE()-1
,@DAY VARCHAR(10)='',@MONTH VARCHAR(10)='',@YEAR VARCHAR(10)='',@MONTH_NAME VARCHAR(10) 
SET @DAY =format(@CURRENT_DATE,'dd')

--SET @MONTH=MONTH(DATEADD(MM,0,@CURRENT_DATE))
SET @MONTH=FORMAT(@CURRENT_DATE,'MM')

SET @YEAR=YEAR(@CURRENT_DATE)
SET @MONTH_NAME=UPPER(FORMAT(DATEFROMPARTS(1900, @MONTH, 1), 'MMM', 'en-US'))
DECLARE @SQL_BULK VARCHAR(MAX)
DECLARE @sql_Create varchar(max)

DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR

DECLARE @DT  varchar(20)=@YEAR+@MONTH+@DAY
DECLARE @MONTHYEAR VARCHAR(20)=@MONTH_NAME+@YEAR+'\'

DECLARE @vCommand nvarchar(4000)
declare @date varchar(10)=format(@CURRENT_DATE,'dd')
DECLARE @DBName sysname
DECLARE @DataPath nvarchar(500)
DECLARE @LogPath nvarchar(500)

DECLARE @DirTree TABLE (subdirectory nvarchar(255), depth INT)
SET @DBName = @date
SET @DataPath = 'D:\MISReports\'+@MONTHYEAR+ @DBName
INSERT INTO @DirTree(subdirectory, depth)
EXEC master.sys.xp_dirtree @DataPath
IF NOT EXISTS (SELECT 1 FROM @DirTree WHERE subdirectory = @DBName)
EXEC master.dbo.xp_create_subdir @DataPath
set @vCommand =N'cd /D "D:\MISReports\'+@MONTHYEAR+@DBName+'\" & "C:\Program Files (x86)\WinSCP\WinSCP.com" /log="D:\ravi\FtpDownload_log.log" /command "open ftp://FINANCE_Amit:iTmA@09(*&^%@172.16.8.11" "get ""/MISReports/'+@MONTH_NAME+@YEAR+'/'+@date+'/*"" -filemask=*.*" "exit"'
EXEC xp_cmdshell  @vCommand
declare @myList table (id int,Name varchar(max))
DECLARE @MIN_LENGTH INT=1,@MAX_LENGTH INT


DECLARE  @PATH_BH varchar(100)= @FILE+'\Headnet_Report_BH'
DECLARE  @PATH_DL varchar(100)= @FILE+'\Headnet_Report_DL'
DECLARE  @PATH_GJ varchar(100)= @FILE+'\Headnet_Report_GJ'
DECLARE  @PATH_HR varchar(100)= @FILE+'\Headnet_Report_HR'
DECLARE  @PATH_JH varchar(100)= @FILE+'\Headnet_Report_JH'
DECLARE  @PATH_KK varchar(100)= @FILE+'\Headnet_Report_KK'
DECLARE  @PATH_KL varchar(100)= @FILE+'\Headnet_Report_KL'
DECLARE  @PATH_MH varchar(100)= @FILE+'\Headnet_Report_MH'
DECLARE  @PATH_MP varchar(100)= @FILE+'\Headnet_Report_MP'
DECLARE  @PATH_RJ varchar(100)= @FILE+'\Headnet_Report_RJ'
DECLARE  @PATH_UK varchar(100)= @FILE+'\Headnet_Report_UK'
DECLARE  @PATH_UP varchar(100)= @FILE+'\Headnet_Report_UP'
DECLARE  @PATH_WB varchar(100)= @FILE+'\Headnet_Report_WB'
DECLARE  @PATH_Trans varchar(100)= @FILE+'\transactionReport'
DECLARE  @PATH_Summary varchar(100)= @FILE+'\Headnet_Summary'
DECLARE  @PATH_Recharge varchar(100)= @FILE+'\Delay_In_Recharge'
DECLARE  @PATH_Coll varchar(100)= @FILE+'\MASTER_COLLECTION_REPORT'
DECLARE  @PATH_Coll_INV varchar(100)= @FILE+'\MASTER_COLLECTION_REPORT_INV'
DECLARE  @PATH_ALC_BH varchar(100)= @FILE+'\Active_ALC_BH'
DECLARE  @PATH_ALC_DL varchar(100)= @FILE+'\Active_ALC_DL'
DECLARE  @PATH_ALC_GJ varchar(100)= @FILE+'\Active_ALC_GJ'
DECLARE  @PATH_ALC_HR varchar(100)= @FILE+'\Active_ALC_HR'
DECLARE  @PATH_ALC_JH varchar(100)= @FILE+'\Active_ALC_JH'
DECLARE  @PATH_ALC_KK varchar(100)= @FILE+'\Active_ALC_KK'
DECLARE  @PATH_ALC_KL varchar(100)= @FILE+'\Active_ALC_KL'
DECLARE  @PATH_ALC_MH varchar(100)= @FILE+'\Active_ALC_MH'
DECLARE  @PATH_ALC_MP varchar(100)= @FILE+'\Active_ALC_MP'
DECLARE  @PATH_ALC_RJ varchar(100)= @FILE+'\Active_ALC_RJ'
DECLARE  @PATH_ALC_UK varchar(100)= @FILE+'\Active_ALC_UK'
DECLARE  @PATH_ALC_UP varchar(100)= @FILE+'\Active_ALC_UP'
DECLARE  @PATH_ALC_WB varchar(100)= @FILE+'\Active_ALC_WB'

DECLARE  @PATH_HWTrans varchar(100)= @FILE+'\HWNW\hwtransactionReport'
DECLARE  @PATH_HWColl varchar(100)= @FILE+'\HWNW\NW_HW_MASTER_COLLECTION_REPORT'
DECLARE  @PATH_HWColl_INV varchar(150)= @FILE+'\HWNW\NW_HW_MASTER_COLLECTION_REPORT_INV'
DECLARE  @PATH_HWHN varchar(100)= @FILE+'\HWNW\Headnet_Report_NW_HW_ACTIVE'
DECLARE  @PATH_HWHNI varchar(100)= @FILE+'\HWNW\Headnet_Report_NW_HW_INACTIVE'
DECLARE  @PATH_ALC_HWBH varchar(100)= @FILE+'\HWNW\Active_ALC_BIHAR'
DECLARE  @PATH_ALC_HWCHH varchar(100)= @FILE+'\HWNW\Active_ALC_CHHATTISGARH'
DECLARE  @PATH_ALC_HWDL varchar(100)= @FILE+'\HWNW\Active_ALC_DELHI'
DECLARE  @PATH_ALC_HWHR varchar(100)= @FILE+'\HWNW\Active_ALC_HARYANA'
DECLARE  @PATH_ALC_HWUP varchar(100)= @FILE+'\HWNW\Active_ALC_UTTARPRADESH'
DECLARE  @PATH_ALC_HWUK varchar(100)= @FILE+'\HWNW\Active_ALC_UTTARAKHAND'
DECLARE  @PATH_ALC_HWKL varchar(100)= @FILE+'\HWNW\Active_ALC_KERALA'
DECLARE  @PATH_ALC_HWMH varchar(100)= @FILE+'\HWNW\Active_ALC_MAHARASHTRA'
DECLARE  @PATH_ALC_HWMP varchar(100)= @FILE+'\HWNW\Active_ALC_MADHYAPRADESH'
DECLARE  @PATH_ALC_HWRJ varchar(100)= @FILE+'\HWNW\Active_ALC_RAJASTHAN'

insert into @myList values (1,@PATH_BH), (2,@PATH_DL), (3,@PATH_GJ), (4,@PATH_HR), (5,@PATH_JH),(6,@PATH_KK),(7,@PATH_KL),(8,@PATH_MH),(9,@PATH_MP),(10,@PATH_RJ),(11,@PATH_UK),(12,@PATH_UP),(13,@PATH_WB)
,(14,@PATH_Trans),(15,@PATH_Summary),(16,@PATH_Recharge),(17,@PATH_Coll),(18,@PATH_ALC_BH),(19,@PATH_ALC_DL)
,(20,@PATH_ALC_GJ),(21,@PATH_ALC_HR),(22,@PATH_ALC_JH),(23,@PATH_ALC_KK),(24,@PATH_ALC_KL),(25,@PATH_ALC_MH),(26,@PATH_ALC_MP)
,(27,@PATH_ALC_RJ),(28,@PATH_ALC_UK),(29,@PATH_ALC_UP),(30,@PATH_ALC_WB),(31,@PATH_Coll_INV),(32,@PATH_HWColl)
,(33,@PATH_HWColl_INV),(34,@PATH_HWHN),(35,@PATH_HWHNI),(36,@PATH_ALC_HWBH),(37,@PATH_ALC_HWCHH),(38,@PATH_ALC_HWDL)
,(39,@PATH_ALC_HWHR),(40,@PATH_ALC_HWUP),(41,@PATH_ALC_HWUK),(42,@PATH_ALC_HWKL),(43,@PATH_ALC_HWMH),(44,@PATH_ALC_HWMP)
,(45,@PATH_ALC_HWRJ),(46,@PATH_HWTrans)


SET @MAX_LENGTH=(select COUNT(Name) from @myList)
declare @Path_Name varchar(max)=''
WHILE(@MIN_LENGTH<=@MAX_LENGTH)
BEGIN
select @Path_Name=name from @myList where id=@MIN_LENGTH
declare @Extract nvarchar(500)
set @Extract=N'""C:\Program Files\7-zip\7z" x "D:\MISReports\'+@MONTHYEAR+@Path_Name +'.zip" -o"D:\MISReports\'+ @MONTHYEAR+@FILE+'\""'
exec xp_cmdshell @Extract
set @MIN_LENGTH=@MIN_LENGTH+1
 end

 end
GO


