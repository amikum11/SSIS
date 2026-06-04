USE FN_MIS
--CREATE  TABLE TEMP (Main_Trial_Code VARCHAR(500),Particulars VARCHAR(500), Company VARCHAR(500),Amount VARCHAR(50),Month VARCHAR(50))
BULK INSERT TEMP
FROM 'D:\PL\MAR23.csv'
WITH (FIRSTROW = 1,
    FIELDTERMINATOR = '|',
    ROWTERMINATOR='0x0A',
    MAXERRORS=4);

DELETE TEMP WHERE COMPANY='COMPANY'

DECLARE @Report_date date Set @Report_date = '2023-03-31'
INSERT INTO PL ( Main_Trial_Code,Particulars,Company,Amount,Month) 
SELECT Main_Trial_Code,Particulars,Company, cast(Amount as numeric(20,2)) AMOUNT FROM TEMP
--=====================================================================================================================================
--CREATE  TABLE PARTICULARS (Anylasis VARCHAR(50),Main_Trial_Code VARCHAR(50),Particulars VARCHAR(500),ITEM VARCHAR(150),ITEM1 VARCHAR(150),Report_Format  VARCHAR(500))
BULK INSERT PARTICULARS
FROM 'D:\PL\PARTICULARS.csv'
WITH (FIRSTROW = 1,
    FIELDTERMINATOR = '|',
    ROWTERMINATOR='0x0A',
    MAXERRORS=4);

DELETE PARTICULARS WHERE Anylasis='Anylasis'
--=====================================================================================================================================
CREATE  TABLE FORMAT (S_No VARCHAR(50),HEAD VARCHAR(250))
BULK INSERT FORMAT
FROM 'D:\PL\Report_format.csv'
WITH (FIRSTROW = 1,
    FIELDTERMINATOR = '|',
    ROWTERMINATOR='0x0A',
    MAXERRORS=4);

DELETE FORMAT WHERE S_No ='S.No.'

select * from format

