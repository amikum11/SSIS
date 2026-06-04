USE [HW_ALC]
GO

/****** Object:  StoredProcedure [dbo].[Sp_Alacarte_live]    Script Date: 4/1/2025 7:33:50 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



--select count(lcocode) from HN21NOV2023
--select sstate from HP21NOV2023 group by sstate
--drop table OBRMBH
--drop table AP21NOV2023
--exec Sp_Alacarte_live


CREATE OR ALTER   proc [dbo].[Sp_Alacarte_live]
@Fdate date

as
begin
declare @myList table (id int,Name varchar(max))
DECLARE @MIN_LENGTH INT=1,@MAX_LENGTH INT

declare @CURRENT_DATE DATE=''
 IF(@Fdate !='')
	begin
	set @CURRENT_DATE=@Fdate
	
	end
	ELSE
	BEGIN
	set @CURRENT_DATE=GETDATE()-1
	END

declare @DAY VARCHAR(10)='',@MONTH VARCHAR(10)='',@YEAR VARCHAR(10)='',@MONTH_NAME VARCHAR(10) 
SET @DAY =FORMAT(@CURRENT_DATE, 'dd')
--SET @MONTH=MONTH(DATEADD(MM,0,@CURRENT_DATE))
SET @MONTH=FORMAT(@CURRENT_DATE,'MM')
SET @YEAR=YEAR(@CURRENT_DATE)
SET @MONTH_NAME=UPPER(FORMAT(DATEFROMPARTS(1900, @MONTH, 1), 'MMM', 'en-US'))

DECLARE @SQL_BULK VARCHAR(MAX)
DECLARE @sql_Create varchar(max)
DECLARE @TABLE_NAME nvarchar(100)='ALC'+@DAY+@MONTH_NAME+@YEAR
DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR
DECLARE @DT  varchar(20)=@YEAR+'-'+@MONTH+'-'+@DAY

DECLARE  @PATH_TRANSd varchar(100)='dir "D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\*.CSV" /B'
declare @filetable table(fName varchar(100))
declare @filefound INT
INSERT INTO @filetable (fName) EXEC xp_cmdshell @PATH_TRANSd
select @filefound=COUNT(fName) from 	@filetable		where fName LIKE 'Active_ALC%.csv'


IF(@filefound=10)
BEGIN
DECLARE  @PATH_BH varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_BIHAR.CSV'
DECLARE  @PATH_CH varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_CHHATTISGARH.CSV'
DECLARE  @PATH_DL varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_DELHI.CSV'
DECLARE  @PATH_HR varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_HARYANA.CSV'
DECLARE  @PATH_KL varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_KERALA.CSV'
DECLARE  @PATH_MP varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_MADHYAPRADESH.CSV'
DECLARE  @PATH_MH varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_MAHARASHTRA.CSV'
DECLARE  @PATH_RJ varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_RAJASTHAN.CSV'
DECLARE  @PATH_UK varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_UTTARAKHAND.CSV'
DECLARE  @PATH_UP varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Active_ALC_UTTARPRADESH.CSV'



insert into @myList values (1,@PATH_BH), (2,@PATH_CH), (3,@PATH_DL), (4,@PATH_HR), (5,@PATH_KL),(6,@PATH_MP),(7,@PATH_MH),(8,@PATH_RJ),(9,@PATH_UK),(10,@PATH_UP)



SET @MAX_LENGTH=(select COUNT(Name) from @myList)

declare @Path_Name varchar(max)=''
set @sql_Create='CREATE table '+@TABLE_NAME+'   (STBActDT VARCHAR(15), AccountNo VARCHAR(50), STBID VARCHAR(50), SIMID VARCHAR(50), BillingEntity VARCHAR(100), STATE VARCHAR(50), CITY VARCHAR(50),  
			JV_CODE VARCHAR(50), JVNAME VARCHAR(100), LCOCODE VARCHAR(50), LCONAME VARCHAR(100), MAINKEY VARCHAR(50), BOXTYPE VARCHAR(50), PROPLANCODE VARCHAR(50), 
			AlcActDt Date, AlcDeactDt Date, PlanName VARCHAR(150), AddPkgCode VARCHAR(150), AlcStatus VARCHAR(50), AccountStatus VARCHAR(50), B2BPrice Numeric (18,2), 
			B2CPrice Numeric (18,2), CASID VARCHAR(50), BouquetCode VARCHAR(50), PACKAGE_TYPE VARCHAR(50), PLAN_POID VARCHAR(50)
			 )'
EXEC (@sql_Create)


WHILE(@MIN_LENGTH<=@MAX_LENGTH)
BEGIN
select @Path_Name=name from @myList where id=@MIN_LENGTH

 SET @SQL_BULK = 'BULK INSERT ALC_TEST FROM ''' + @Path_Name + ''' WITH(FIRSTROW = 1,FIELDTERMINATOR = ''|'',ROWTERMINATOR = ''0x0a'',MAXERRORS=4)'
 EXEC (@SQL_BULK)
DELETE FROM ALC_TEST WHERE STB= 'STB'

set @sql_Create='INSERT INTO '+@TABLE_NAME+' (STBActDT, AccountNo, STBID, SIMID, BillingEntity, STATE, CITY, JV_CODE, JVNAME, LCOCODE, LCONAME, MAINKEY, BOXTYPE, 
		PROPLANCODE, AlcActDt, AlcDeactDt, PlanName, AddPkgCode, B2BPrice, B2CPrice, AlcStatus, AccountStatus, CASID, BouquetCode, PACKAGE_TYPE, PLAN_POID )

SELECT	STBActivationDate, AccountNo, STB, VC, BillingEntity, STATE, CITY, JV_CODE, JVNAME, LCOCODE, LCONAME, MAINKEY, BOXTYPE, 
		PROPLANCODE, AlacarteActivatedDate, AlacarteDeactivatedDate, PlanName, AdditionalPackageCode, CAST(PriceofAlcPackageB2B as Numeric (18,2)) as B2BPrice, 
		CAST(PriceofAlcPackageB2C as numeric (18,2)) as B2CPrice, AlacarteStatus, AccountStatus, CASID, BouquetCode, PACKAGE_TYPE, PLAN_POID
FROM ALC_TEST'
EXEC (@sql_Create)
insert into Alc_log(TABLE_NAME,_STATE,STATUS,CreatedDate)values(@TABLE_NAME,@Path_Name,'success',@CURRENT_DATE)
truncate TABLE ALC_TEST
SET @MIN_LENGTH  = @MIN_LENGTH  + 1

END

--=======================================================================================================================================
--cast('MM-DD-YYYY' as date)
--declare @packname varchar(20)='DD PACK'
--set @SQL_BULK=
--'INSERT INTO PBI.DBO.NCF(STATE, LCOCODE, AddPkgCode, STBID, Report_date)
--SELECT X3.STATE, X3.LCOCODE, X3. AddPkgCode, X3.STBID ,cast('''+@DT+''' as date) as Report_date 
--FROM
--(
--SELECT X2.STATE, X2.LCOCODE, X2.STBID, X2.AlcStatus, X2.AccountStatus, MAX(X2.AddPkgCode) AddPkgCode, MAX(X2.B2CPrice) B2CPrice, MAX(X2.AlcDeactDt) AS AlcDeactDt
--FROM
--(
--SELECT X.STATE, X.STBID, X.B2CPrice, X1.AlcStatus, X1.AccountStatus, X1.AddPkgCode, X1.AlcDeactDt, X1.LCOCODE
--FROM
--(
--SELECT DISTINCT STBID, STATE, MAX(AddPkgCode) AS AddPkgCode, MAX(B2CPrice) AS B2CPrice FROM ALC.DBO.'+@TABLE_NAME+' GROUP BY STBID, STATE
--) X
--LEFT OUTER JOIN
--(
--SELECT STBID, LCOCODE, AlcStatus, AccountStatus, AddPkgCode, B2CPrice, CAST(AlcDeactDt AS DATE) AS AlcDeactDt FROM ALC.DBO.'+@TABLE_NAME+'
--) X1 ON (X.STBID = X1.STBID and X.B2CPrice = X1.B2CPrice)
--) X2 GROUP BY X2.STATE, X2.LCOCODE, X2.STBID, X2.AlcStatus, X2.AccountStatus
--)X3 WHERE X3.AddPkgCode = '''+@packname+''''
--exec (@SQL_BULK)

----======================================================================




END
ELSE
PRINT 'FILE NOT FOUND'
END
GO


