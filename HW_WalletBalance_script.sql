USE [HW_Walletbalance]

declare @CURRENT_DATE DATE='2025-04-08'
declare @executable nvarchar(max)
declare  @DAY VARCHAR(10)='',@MONTH VARCHAR(10)='',@YEAR VARCHAR(10)='',@MONTH_NAME VARCHAR(10) 
SET @DAY =FORMAT(@CURRENT_DATE, 'dd')
--SET @MONTH=MONTH(DATEADD(MM,0,@CURRENT_DATE))
SET @MONTH =FORMAT(@CURRENT_DATE, 'MM')
SET @YEAR=YEAR(@CURRENT_DATE)
SET @MONTH_NAME=UPPER(FORMAT(DATEFROMPARTS(1900, @MONTH, 1), 'MMM', 'en-US'))
DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR
DECLARE  @PATH_Walletd varchar(100)='D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\HWNW\Walletbalance.xlsx'
DECLARE  @PATH_WalletdACT varchar(100)='D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\HWNW\Wallet-2_Balance.xlsx'
declare @dt varchar(50)=@CURRENT_DATE


set @executable = '
INSERT HW_Walletbalance.DBO.WALLET_BAL 
SELECT A.LCO_CODE, A.STATE, LCO_STATUS, CAST(A.WALLET_BAL AS numeric(18,2)) WALLET_BAL, '''+@dt+'''
FROM
(
SELECT * FROM OPENROWSET(''Microsoft.ACE.OLEDB.12.0'', ''Excel 12.0;
          DATABASE='+@PATH_Walletd+''',
		 ''Select * from [Sheet 1$];'')
)A	 '
EXEC (@executable)


set @executable = '
INSERT HW_Walletbalance.DBO.WALLET_BAL_ACT 
SELECT A.LCO_CODE, A.STATE, LCO_STATUS, CAST(A.WALLET_BAL AS numeric(18,2)) WALLET_BAL, '''+@dt+'''
FROM
(
SELECT * FROM OPENROWSET(''Microsoft.ACE.OLEDB.12.0'', ''Excel 12.0;
          DATABASE='+@PATH_WalletdACT+''',
		 ''Select * from [Sheet1$];'')
)A	 '
EXEC (@executable)


--select Report_Date, sum(WALLET_BAL) from HW_Walletbalance.dbo.WALLET_BAL group by Report_Date order by Report_Date desc
--select Report_Date, sum(WALLET_BAL) from HW_Walletbalance.dbo.WALLET_BAL_ACT group by Report_Date order by Report_Date

