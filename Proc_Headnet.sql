USE [HW_OBRM]
GO

/****** Object:  StoredProcedure [dbo].[Sp_Headnet_live]    Script Date: 3/4/2025 4:35:37 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE OR ALTER   proc [dbo].[Sp_Headnet_live]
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

declare  @DAY VARCHAR(10)='',@MONTH VARCHAR(10)='',@YEAR VARCHAR(10)='',@MONTH_NAME VARCHAR(10) 
SET @DAY =FORMAT(@CURRENT_DATE, 'dd')
--SET @MONTH=MONTH(DATEADD(MM,0,@CURRENT_DATE))
SET @MONTH=FORMAT(@CURRENT_DATE,'MM')
SET @YEAR=YEAR(@CURRENT_DATE)
SET @MONTH_NAME=UPPER(FORMAT(DATEFROMPARTS(1900, @MONTH, 1), 'MMM', 'en-US'))



DECLARE @SQL_BULK VARCHAR(MAX)
DECLARE @sql_Create varchar(max)
DECLARE @TABLE_NAME nvarchar(100)='HN'+@DAY+@MONTH_NAME+@YEAR
DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR
DECLARE @DT  varchar(20)=@YEAR+@MONTH+@DAY
DECLARE  @PATH_HWA varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Headnet_Report_NW_HW_ACTIVE.CSV'
DECLARE  @PATH_HWI varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\Headnet_Report_NW_HW_INACTIVE.CSV'

insert into @myList values (1,@PATH_HWA), (2,@PATH_HWI)



SET @MAX_LENGTH=(select COUNT(Name) from @myList)

DECLARE  @PATH_TRANSd varchar(100)='dir "D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\*.CSV" /B'
declare @filetable table(fName varchar(100))
declare @filefound INT
INSERT INTO @filetable (fName) EXEC xp_cmdshell @PATH_TRANSd
select @filefound=COUNT(fName) from 	@filetable		where fName LIKE 'Headnet_Report%.csv'




IF(@filefound=2)
BEGIN
		declare @Path_Name varchar(max)=''
		set @sql_Create='CREATE table '+@TABLE_NAME+'   (HEADEND Varchar (50), STB Varchar (50), VC Varchar (50), SIMIDN Varchar (50), NDS_NO Varchar(50), Legacy_Account_No Varchar (50), Account_No Varchar (50), 
		             STB_Activation_Date DATE, MAINKEY Varchar (50), PINCode Varchar (50), PackageCode Varchar (50), ProPlanCode Varchar (50), ContactName Varchar (250), 
		             PHONENUMBER1 Varchar (150), CAFReserve Varchar (50), JV_Code Varchar (50), JVCode Varchar (50), JVNAME Varchar (150), LCOCode Varchar (50), Legacy_LCOCode Varchar (50),
		             LCOName Varchar (150),  Point_SP_PP Varchar (50), Billing_Entity Varchar (250), SState Varchar (50), City Varchar (50), AccountStatus Varchar (50),
		             StoreCode Varchar (50), Legacy_Store_Code Varchar (50), StoreName Varchar (150), AreaDetails Varchar (250), BoxType Varchar (50), Base_Expiry DATE, scheme_Name varchar(250)
					 )'
		EXEC (@sql_Create)
		
		
		WHILE(@MIN_LENGTH<=@MAX_LENGTH)
		BEGIN
		select @Path_Name=name from @myList where id=@MIN_LENGTH
		
		 SET @SQL_BULK = 'BULK INSERT HEADNET_TEMP FROM ''' + @Path_Name + ''' WITH(FIRSTROW = 1,FIELDTERMINATOR = ''|'',ROWTERMINATOR = ''0x0a'',MAXERRORS=4)'
		 EXEC (@SQL_BULK)
		DELETE FROM HEADNET_TEMP WHERE HeadEnd ='HeadEnd'
		DELETE FROM HEADNET_TEMP WHERE Base_Expiry ='NDS'
        DELETE from HEADNET_TEMP  where Base_Expiry ='VM' 
		 DELETE from HEADNET_TEMP  where Base_Expiry ='JVM' 
		DELETE from HEADNET_TEMP  where Base_Expiry ='GOSPELL'
		DELETE from HEADNET_TEMP  where Base_Expiry ='GORAKHPUR'
	    

		set @sql_Create='INSERT INTO '+@TABLE_NAME+' (HEADEND,STB,VC, SIMIDN, NDS_NO,	Legacy_Account_No, Account_No, STB_Activation_Date, MAINKEY, PINCode, PackageCode, ProPlanCode,
		                ContactName, PHONENUMBER1, CAFReserve, JV_Code, JVCode, JVNAME, LCOCode, Legacy_LCOCode, LCOName, Point_SP_PP, Billing_Entity,
						SState, City, AccountStatus, StoreCode, Legacy_Store_Code, StoreName, AreaDetails, BoxType, Base_Expiry, scheme_Name)
		SELECT HEADEND,STB,VC, IIf(Mainkey = ''JVM'', SUBSTRING(VC, 2, 10), IIf(MainKey like ''0%'',Left(Replace(LTrim(Replace(VC,''0'','' '')),'' '',''0''),(Len(Replace(LTrim(Replace(VC,''0'','' '')),'' '',''0''))-1)),
		       IIf(MainKey like ''1%'',Left(VC,10),VC))) as SIMIDN, NDS_NO,	Legacy_Account_No, Account_No, CAST(RIGHT(STB_Activation_Date,9) AS DATE) AS STB_Activation_Date, MAINKEY, PINCode, PackageCode, ProPlanCode,
		       ContactName, PHONENUMBER1, CAFReserve, JV_Code, JVCode, JVNAME, LCOCode, Legacy_LCOCode, LCOName, Point_SP_PP, Billing_Entity,
			   SState, City, AccountStatus, StoreCode, Legacy_Store_Code, StoreName, AreaDetails, BoxType, CAST(RIGHT(Base_Expiry,9) AS DATE) AS Base_Expiry, scheme_Name
		FROM HEADNET_TEMP WHERE AccountStatus IN (''Active'',''InActive'')'
		EXEC (@sql_Create)
		insert into Headnet_log(TABLE_NAME,_STATE,CreatedDate)values(@TABLE_NAME,@Path_Name,@CURRENT_DATE)
		truncate TABLE HEADNET_TEMP
		SET @MIN_LENGTH  = @MIN_LENGTH  + 1
		
		END
		

--=======================================================================================================================================
----cast('MM-DD-YYYY' as date)
--		set @SQL_BULK=
--		'INSERT INTO PBI.DBO.UNB( SState,City,LCOCode,LCOName,JV_Code,JVNAME,Base_Expiry,scheme_Name,AccountStatus,STB,Days,SCHEME_MRP,Free_Days,CATEGARY,Report_date)
--		SELECT X2.SState, X2.City, X2.LCOCode, X2.LCOName, X2.JV_Code, X2.JVNAME,  X2.Base_Expiry, X2.scheme_Name, X2.AccountStatus, X2.STB, X2.Days, X2.SCHEME_MRP,X2.Free_Days,
--		       CASE 
--			       WHEN CAST(X2.Days AS int) = CAST(X2.Free_Days AS int) THEN ''Unbilled''
--				   ELSE ''Billed'' END AS CATEGARY,convert(datetime,'''+@DT+''') as Report_date
--		FROM
--		(SELECT X1.SState, X1.City, X1.LCOCode, X1.LCOName, X1.JV_Code, X1.JVNAME,  X1.Base_Expiry, X1.scheme_Name, X1.AccountStatus, X1.STB, X1.Days, X1.SCHEME_MRP,
--		 CASE 
--		            WHEN X1.SCHEME_MRP =351 THEN ''30''
--			        WHEN X1.SCHEME_MRP =225 THEN ''60''
--					WHEN X1.SCHEME_MRP =250 THEN ''180''
--					WHEN X1.SCHEME_MRP IS NULL THEN ''60''
--					WHEN X1.SCHEME_MRP = 100  AND X1.scheme_Name LIKE ''%Kanpur%''THEN ''90''
--					WHEN X1.SCHEME_MRP = 100  AND X1.scheme_Name LIKE ''%Varanasi%''THEN ''30''
--					WHEN X1.SCHEME_MRP =450 THEN ''360''
--					WHEN X1.SCHEME_MRP =149 THEN ''60''
--					ELSE ''NA'' END AS Free_Days
--		FROM
--		(SELECT X.SState, X.City, X.LCOCode, X.LCOName, X.JV_Code, X.JVNAME,  X.Base_Expiry, X.scheme_Name, X.AccountStatus, X.STB, X.Days, X.SCHEME_MRP
--		FROM
--		(
--		(SELECT SState, City, LCOCode,STB_Activation_Date, LCOName,JV_Code, JVNAME,  Base_Expiry, scheme_Name, AccountStatus, STB, DATEDIFF(Day, STB_Activation_Date, Base_Expiry)+1 AS Days 
--		    ,SUBSTRING(scheme_Name, PATINDEX(''%[0-9]%'', scheme_Name), (CASE WHEN PATINDEX(''%[^0-9]%'', STUFF(scheme_Name, 1, (PATINDEX(''%[0-9]%'', scheme_Name) - 1), '''')) = 0
--		       THEN LEN(scheme_Name) ELSE (PATINDEX(''%[^0-9]%'', STUFF(scheme_Name, 1, (PATINDEX(''%[0-9]%'', scheme_Name) - 1),''''))) - 1
--		END )) AS SCHEME_MRP
--		FROM OBRM.DBO.'+@TABLE_NAME+' WHERE scheme_Name is not null)
--		)X WHERE X.SCHEME_MRP IN (''450'', ''351'', ''225'', ''149'') OR scheme_Name IN (''WIN BACK DTH-GOLD'') 
		
--		UNION ALL
		
--		SELECT X.SState, X.City, X.LCOCode, X.LCOName, X.JV_Code, X.JVNAME,  X.Base_Expiry, X.scheme_Name, X.AccountStatus, X.STB, X.Days, X.SCHEME_MRP
--		FROM
--		(
--		(SELECT SState, City, LCOCode,STB_Activation_Date, LCOName,JV_Code, JVNAME,  Base_Expiry, scheme_Name, AccountStatus, STB, DATEDIFF(Day, STB_Activation_Date, Base_Expiry)+1 AS Days 
--		    ,SUBSTRING(scheme_Name, PATINDEX(''%[0-9]%'', scheme_Name), (CASE WHEN PATINDEX(''%[^0-9]%'', STUFF(scheme_Name, 1, (PATINDEX(''%[0-9]%'', scheme_Name) - 1), '''')) = 0
--		       THEN LEN(scheme_Name) ELSE (PATINDEX(''%[^0-9]%'', STUFF(scheme_Name, 1, (PATINDEX(''%[0-9]%'', scheme_Name) - 1),''''))) - 1
--		END )) AS SCHEME_MRP
--		FROM OBRM.DBO.'+@TABLE_NAME+' WHERE scheme_Name is not null)
--		)X WHERE (scheme_Name LIKE ''%Special%'' AND SCHEME_MRP = ''250'') OR (scheme_Name LIKE ''%Varanasi%'' AND SCHEME_MRP = ''100'') OR (scheme_Name LIKE ''%Kanpur%'' AND SCHEME_MRP = ''100'')
--		)X1)X2'
--		exec (@SQL_BULK)
----======================================================================
     END

	 ELSE
	 PRINT 'FILE NOT FOUND'

END
GO


