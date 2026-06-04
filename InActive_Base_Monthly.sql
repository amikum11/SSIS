SELECT * FROM OBRM.DBO.HN31MAR2024 WHERE LCOCode in (
(
SELECT X1.LCOCode
FROM
(
SELECT *
FROM
(
SELECT SState, LCOCode, Billing_Entity, AccountStatus, Base_Expiry,DATEDIFF(Day, Base_Expiry, CAST(GETDATE()-15 AS date)) AS AON, STB
FROM OBRM.DBO.HN31MAR2024 WHERE AccountStatus ='InActive'
)X WHERE DATEDIFF(Day, Base_Expiry, CAST(GETDATE()-15 AS date)) IS NULL OR DATEDIFF(Day, Base_Expiry, CAST(GETDATE()-15 AS date)) < 0





SELECT X.SState, X.LCOCode,Billing_Entity, CASE WHEN X.AON <0  THEN 'A Temp_InActive'
                                 WHEN X.AON >=0 AND X.AON <=30 THEN 'B 1-30'
                                 WHEN X.AON >30 AND X.AON <=60 THEN 'C 30-60'
								 WHEN X.AON >60 AND X.AON <=90 THEN 'D 60-90'
                                 WHEN X.AON >90 THEN 'E 90+' END "AON_BKT",
						COUNT(X.STB) AS SUB
FROM
(
SELECT SState, LCOCode,Billing_Entity, AccountStatus,DATEDIFF(Day, Base_Expiry, CAST(GETDATE()-15 AS date)) AS AON, STB
FROM OBRM.DBO.HN31MAR2024 WHERE AccountStatus ='InActive'
)X GROUP BY X.SState, X.LCOCode, Billing_Entity,CASE WHEN X.AON <0  THEN 'A Temp_InActive'
                                 WHEN X.AON >=0 AND X.AON <=30 THEN 'B 1-30'
                                 WHEN X.AON >30 AND X.AON <=60 THEN 'C 30-60'
								 WHEN X.AON >60 AND X.AON <=90 THEN 'D 60-90'
                                 WHEN X.AON >90 THEN 'E 90+' END
