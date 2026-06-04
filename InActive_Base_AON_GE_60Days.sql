SELECT SSTATE,Account_NO, STB, VC, LCOCode,NDS_NO  FROM OBRM.DBO.HN31MAR2025 WHERE AccountStatus='InActive' and DATEDIFF(DAY, Base_Expiry,'2025-04-01')>60 AND VC NOT IN (
SELECT X4.VC_number
FROM
(
SELECT X3.STB_ID,X3.VC_number,X3.ORFR_date,X3.rrank,X3.FREE_DAYS,X3.STB_Activation_Date, DATEDIFF(day,X3.STB_Activation_Date,'2025-04-01') AON
FROM
(
SELECT X1.STB_ID,X1.VC_number,X1.ORFR_date,X1.rrank,X1.FREE_DAYS,X2.STB_Activation_Date
FROM
(
SELECT X.STB_ID,X.VC_number,X.ORFR_date,X.rrank,X.FREE_DAYS
FROM
(
select STB_ID,VC_number,ORFR_date, ROW_NUMBER() OVER(PARTITION BY STB_id order BY ORFR_date desc) rrank,cast(Cashback_Months as numeric)*30 FREE_DAYS from ACTIVATION.dbo.Issuance_details  where (cast(Cashback_Months as numeric)*30)>0 
)X WHERE X.rrank=1
)X1
LEFT OUTER JOIN
(
SELECT STB, VC, STB_Activation_Date, Base_Expiry,DATEDIFF(DAY, Base_Expiry,'2025-04-01') InActive_Days_Exp FROM OBRM.DBO.HN31MAR2025 WHERE AccountStatus='InActive' and DATEDIFF(DAY, Base_Expiry,'2025-04-01')>60
)X2 ON X1.VC_number=X2.VC
)X3 WHERE X3.STB_Activation_Date is not null
)X4 WHERE X4.FREE_DAYS >=X4.AON
) AND LCOCode IN (
'1268331879')