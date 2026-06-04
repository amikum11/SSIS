USE [WALLETEBALANCE]
GO

/****** Object:  StoredProcedure [dbo].[WALLET]    Script Date: 12/12/2023 10:12:33 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER PROC [dbo].[WALLET]
AS 
BEGIN

declare @CURRENT_DATE DATE=getdate()-1
declare @executable nvarchar(max)
declare  @DAY VARCHAR(10)='',@MONTH VARCHAR(10)='',@YEAR VARCHAR(10)='',@MONTH_NAME VARCHAR(10) 
SET @DAY =FORMAT(@CURRENT_DATE, 'dd')
SET @MONTH=MONTH(DATEADD(MM,0,@CURRENT_DATE))
SET @YEAR=YEAR(@CURRENT_DATE)
SET @MONTH_NAME=UPPER(FORMAT(DATEFROMPARTS(1900, @MONTH, 1), 'MMM', 'en-US'))
DECLARE @FILE VARCHAR(100)=@DAY+'\DailyMIS'+@DAY+@MONTH+@YEAR
DECLARE  @PATH_Walletd varchar(100)='D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\Walletbalance.xlsx'
DECLARE  @PATH_WalletdACT varchar(100)='D:\MISReports\'+@MONTH_NAME+@YEAR+'\'+@FILE+'\Wallet-2_balance.xlsx'
declare @dt varchar(50)=@CURRENT_DATE


set @executable = '
INSERT WALLETEBALANCE.DBO.WALLET_BAL 
SELECT A.LCO_CODE, A.STATE, LCO_STATUS, CAST(A.WALLET_BAL AS numeric(18,2)) WALLET_BAL, '''+@dt+'''
FROM
(
SELECT * FROM OPENROWSET(''Microsoft.ACE.OLEDB.12.0'', ''Excel 12.0;
          DATABASE='+@PATH_Walletd+''',
		 ''Select * from [Sheet 1$];'')
)A	 '
EXEC (@executable)


set @executable = '
INSERT WALLETEBALANCE.DBO.WALLET_BAL_ACT 
SELECT A.LCO_CODE, A.STATE, LCO_STATUS, CAST(A.WALLET_BAL AS numeric(18,2)) WALLET_BAL, '''+@dt+'''
FROM
(
SELECT * FROM OPENROWSET(''Microsoft.ACE.OLEDB.12.0'', ''Excel 12.0;
          DATABASE='+@PATH_WalletdACT+''',
		 ''Select * from [Sheet1$];'')
)A	 '
EXEC (@executable)

END
GO


