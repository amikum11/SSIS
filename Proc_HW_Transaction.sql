USE [HW_TRANS]
GO

/****** Object:  StoredProcedure [dbo].[Sp_Trans_live]    Script Date: 3/4/2025 4:41:34 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE OR ALTER     proc [dbo].[Sp_Trans_live]
@Fdate date

as
begin
--TRUNCATE TABLE trs_nov2023
--select count (*) from trs_nov2023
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
DECLARE @TABLE_NAME nvarchar(100)='TRANS_'+@MONTH_NAME+@YEAR
DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR
 DECLARE @FINDTABLE nvarchar(100)=''
  DECLARE @create_table NVARCHAR(MAX)
			 

DECLARE  @PATH_TRANS varchar(100)= 'D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\hwtransactionReport.CSV'
truncate TABLE TRANS
DECLARE  @PATH_TRANSd varchar(100)='dir "D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\nwhwdailyreport\*.CSV" /B'
declare @filetable table(fName varchar(100))
declare @filefound varchar(50)
INSERT INTO @filetable (fName) EXEC xp_cmdshell @PATH_TRANSd
select @filefound=fName from 	@filetable		where fName = 'hwtransactionReport.csv'	
		if(	@filefound!='')	
		begin
			 SET @SQL_BULK = 'BULK INSERT TRANS FROM ''' + @PATH_TRANS + ''' WITH(FIRSTROW = 1,FIELDTERMINATOR = ''|'',ROWTERMINATOR = ''0x0a'',MAXERRORS=4)'
			 EXEC (@SQL_BULK)
			  DELETE FROM TRANS WHERE TXNID ='TXNID' 
			 
			  SELECT @FINDTABLE=NAME FROM SYSOBJECTS WHERE NAME LIKE @TABLE_NAME
			  IF(@FINDTABLE='')
			  BEGIN
			  SET @create_table=N' CREATE TABLE [dbo].'+@TABLE_NAME+'(
					[TXNID] [varchar](50) NULL,
					[PLANID] [varchar](50) NULL,
					[CUSTOMER_ID] [varchar](50) NULL,
					[VC_ID] [varchar](50) NULL,
					[PLAN_NAME] [varchar](150) NULL,
					[PLAN_TYPE] [varchar](100) NULL,
					[TRANSACTION_TYPE] [varchar](50) NULL,
					[REASON] [varchar](150) NULL,
					[USER_ID] [varchar](50) NULL,
					[USER_NAME] [varchar](150) NULL,
					[TRANSACTION_DATE] [datetime] NULL,
					[CUSTOMER_BASE_PRICE] [numeric](18, 2) NULL,
					[LCO_PRICE] [numeric](18, 2) NULL,
					[LCO_DISCOUNT] [numeric](18, 2) NULL,
					[AMOUNT_DEDUCTED] [numeric](18, 2) NULL,
					[DISCOUNT_END_DATE] [varchar](50) NULL,
					[EXPIRY_DATE] [date] NULL,
					[PAYTERM] [varchar](50) NULL,
					[BALANCE] [numeric](18, 2) NULL,
					[LCOCODE] [varchar](50) NULL,
					[LCONAME] [varchar](150) NULL,
					[JVNAME] [varchar](150) NULL,
					[ERPLCO_AC] [varchar](50) NULL,
					[DISTRIBUTOR] [varchar](50) NULL,
					[SUB_DISTRIBUTOR] [varchar](250) NULL,
					[CITY] [varchar](50) NULL,
					[STATE] [varchar](150) NULL,
					[DAS_AREA] [varchar](50) NULL,
					[OBRMSTATUS] [varchar](50) NULL,
					[SOURCE] [varchar](50) NULL,
					[LCO_SHARE] [numeric](18, 2) NULL,
					[DISCOUNT] [numeric](18, 2) NULL,
					[CUST_BASEPRICE] [numeric](18, 2) NULL,
					[CUST_CGST] [numeric](18, 2) NULL,
					[CUST_SGST] [numeric](18, 2) NULL,
					[LCO_BASEPRICE] [numeric](18, 2) NULL,
					[LCO_CGST] [numeric](18, 2) NULL,
					[LCO_SGST] [numeric](18, 2) NULL,
					[CHANNELCOUNT] [numeric](18, 2) NULL,
					[DefrdDays] [int] NULL,
					[WKRev] [numeric](38, 9) NULL,
					[WKDefRev] [numeric](38, 9) NULL,
					[CMRev] [numeric](38, 6) NULL,
					[CMDefdRev] [numeric](38, 6) NULL)'
					EXEC (@create_table)		  
			  END

			  set @SQL_BULK='INSERT INTO '+@TABLE_NAME+' (TXNID,  PLANID,  CUSTOMER_ID, VC_ID, PLAN_NAME, PLAN_TYPE,TRANSACTION_TYPE, REASON, USER_ID, USER_NAME, TRANSACTION_DATE,
						CUSTOMER_BASE_PRICE, LCO_PRICE, LCO_DISCOUNT, AMOUNT_DEDUCTED,DISCOUNT_END_DATE, EXPIRY_DATE, PAYTERM, BALANCE, LCOCODE,
						LCONAME, JVNAME, ERPLCO_AC,DISTRIBUTOR, SUB_DISTRIBUTOR, CITY, STATE, DAS_AREA, OBRMSTATUS, SOURCE, LCO_SHARE,DISCOUNT, 
						CUST_BASEPRICE, CUST_CGST, CUST_SGST, LCO_BASEPRICE, LCO_CGST, LCO_SGST, CHANNELCOUNT)
			
			SELECT	TXNID, PLANID, CUSTOMER_ID, VC_ID, PLAN_NAME, PLAN_TYPE,TRANSACTION_TYPE, REASON, USER_ID, USER_NAME, CAST(TRANSACTION_DATE as datetime) as TRANSACTION_DATE ,
					CAST(CUSTOMER_BASE_PRICE AS numeric(18,2)) as CUSTOMER_BASE_PRICE, CAST(LCO_PRICE AS numeric(18,2)) as LCO_PRICE,
					CAST(LCO_DISCOUNT AS numeric(18,2)) as LCO_DISCOUNT, COALESCE(CAST(AMOUNT_DEDUCTED AS numeric(18,2)),0) AS AMOUNT_DEDUCTED,
					DISCOUNT_END_DATE, CAST(EXPIRY_DATE AS DATE) AS EXPIRY_DATE, PAYTERM, CAST(BALANCE AS numeric(18,2)) as BALANCE, 
					LCOCODE, LCONAME, JVNAME, ERPLCO_AC,DISTRIBUTOR, SUB_DISTRIBUTOR, CITY, STATE, DAS_AREA, OBRMSTATUS, SOURCE, CAST(LCO_SHARE AS numeric(18,2)) AS LCO_SHARE,
					CAST(DISCOUNT AS numeric(18,2)) AS DISCOUNT, CAST(CUST_BASEPRICE AS numeric(18,2)) AS CUST_BASEPRICE, CAST(CUST_CGST AS numeric(18,2)) AS CUST_CGST, 
					CAST(CUST_SGST AS numeric(18,2)) as CUST_SGST, CAST(LCO_BASEPRICE AS numeric(18,2)) AS LCO_BASEPRICE, CAST(LCO_CGST AS numeric(18,2)) AS LCO_CGST, 
					CAST(LCO_SGST AS numeric(18,2)) AS LCO_SGST, CAST(CHANNELCOUNT AS numeric(18,2)) AS CHANNELCOUNT 
				     FROM TRANS'
					exec (@SQL_BULK)


		
DECLARE @DT VARCHAR(20)=@CURRENT_DATE
--SET @SQL_BULK='
--INSERT INTO PBI.DBO.TRANS(STATE, LCOCODE, TRANSACTION_DATE,CR,DB)
--SELECT STATE, LCOCODE,CAST(TRANSACTION_DATE AS DATE) AS TRANSACTION_DATE,
--       SUM(CASE WHEN AMOUNT_DEDUCTED < 0 THEN AMOUNT_DEDUCTED ELSE 0 END) CR,
--       SUM(CASE WHEN AMOUNT_DEDUCTED >= 0 THEN AMOUNT_DEDUCTED ELSE 0 END ) DB		
--	   FROM TRANS.DBO.'+@TABLE_NAME+' WHERE OBRMSTATUS=''Success'' AND CAST(TRANSACTION_DATE AS DATE)= '''+@DT+'''
--	   GROUP BY STATE,LCOCODE, CAST(TRANSACTION_DATE AS DATE)'
--	   EXEC (@SQL_BULK)

			 end

		
		ELSE
			 begin
			 PRINT 'FILE NOT FOUND'
			 end
	END
GO


