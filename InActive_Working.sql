

SELECT X8.SState,X8.STB,X8.VC, X8.STB_Activation_Date, X8.AccountStatus, X8.BoxType, X8.Base_Expiry,X8.A19STATUS,
       X8.A20STATUS,X8.A21STATUS,X8.A22STATUS
FROM
(
SELECT X6.SState,X6.STB,X6.VC, X6.STB_Activation_Date, X6.AccountStatus, X6.BoxType, X6.Base_Expiry,X6.A19STATUS,
       X6.A20STATUS,X6.A21STATUS,X7.A22STATUS
FROM
(
SELECT X4.SState,X4.STB, X4.VC, X4.STB_Activation_Date, X4.AccountStatus, X4.BoxType, X4.Base_Expiry,X4.A19STATUS,X4.A20STATUS,X5.A21STATUS 
FROM
(
SELECT X2.SState,X2.STB, X2.VC, X2.STB_Activation_Date, X2.AccountStatus, X2.BoxType, X2.Base_Expiry,X2.A19STATUS,X3.A20STATUS 
FROM
(
SELECT X.SState,X.STB, X.VC, X.STB_Activation_Date, X.AccountStatus, X.BoxType, X.Base_Expiry,X1.A19STATUS 
FROM
(
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry  FROM OBRM.DBO.HN18FEB2023 WHERE AccountStatus='InActive'
)X
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A19STATUS  FROM OBRM.DBO.HN19FEB2023 WHERE AccountStatus='Active'
)X1 ON X.STB=X1.STB
)X2
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A20STATUS  FROM OBRM.DBO.HN20FEB2023 WHERE AccountStatus='Active'
)X3 ON X2.STB=X3.STB
)X4
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A21STATUS  FROM OBRM.DBO.HN21FEB2023 WHERE AccountStatus='Active'
)X5 ON X4.STB=X5.STB
)X6
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A22STATUS  FROM OBRM.DBO.HN22FEB2023 WHERE AccountStatus='Active'
)X7 ON X6.STB = X7.STB
)X8 WHERE X8.A19STATUS='Active'  AND X8.A20STATUS='Active' AND X8.A21STATUS='Active' AND X8.A22STATUS='Active'



SELECT X6.SState,X6.STB,X6.VC, X6.STB_Activation_Date, X6.AccountStatus, X6.BoxType, X6.Base_Expiry,
       X6.A20STATUS,X6.A21STATUS,X6.A22STATUS
FROM
(
SELECT X4.SState,X4.STB, X4.VC, X4.STB_Activation_Date, X4.AccountStatus, X4.BoxType, X4.Base_Expiry,X4.A20STATUS,X4.A21STATUS,X5.A22STATUS 
FROM
(
SELECT X2.SState,X2.STB, X2.VC, X2.STB_Activation_Date, X2.AccountStatus, X2.BoxType, X2.Base_Expiry,X2.A20STATUS,X3.A21STATUS 
FROM
(
SELECT X.SState,X.STB, X.VC, X.STB_Activation_Date, X.AccountStatus, X.BoxType, X.Base_Expiry,X1.A20STATUS 
FROM
(
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry  FROM OBRM.DBO.HN19FEB2023 WHERE AccountStatus='InActive'
)X
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A20STATUS  FROM OBRM.DBO.HN20FEB2023 WHERE AccountStatus='Active'
)X1 ON X.STB=X1.STB
)X2
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A21STATUS  FROM OBRM.DBO.HN21FEB2023 WHERE AccountStatus='Active'
)X3 ON X2.STB=X3.STB
)X4
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A22STATUS  FROM OBRM.DBO.HN22FEB2023 WHERE AccountStatus='Active'
)X5 ON X4.STB=X5.STB
)X6 WHERE X6.A20STATUS='Active' AND X6.A21STATUS='Active' AND X6.A22STATUS='Active'




SELECT X2.SState,X2.STB, X2.VC, X2.STB_Activation_Date, X2.AccountStatus, X2.BoxType, X2.Base_Expiry,X2.A22STATUS 
FROM
(
SELECT X.SState,X.STB, X.VC, X.STB_Activation_Date, X.AccountStatus, X.BoxType, X.Base_Expiry,X1.A22STATUS 
FROM
(
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry  FROM OBRM.DBO.HN21FEB2023 WHERE AccountStatus='InActive'
)X
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A22STATUS  FROM OBRM.DBO.HN22FEB2023 WHERE AccountStatus='Active'
)X1 ON X.STB=X1.STB
)X2 WHERE X2.A22STATUS ='Active'

SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, InActive_Date INTO EDW.DBO.INACTIVE_18_19_20_21_22D
FROM
(
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, '18' InActive_Date  FROM OBRM.DBO.HN18FEB2023 WHERE AccountStatus='InActive'
UNION
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, '19' InActive_Date  FROM OBRM.DBO.HN19FEB2023 WHERE AccountStatus='InActive'
UNION
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, '20' InActive_Date  FROM OBRM.DBO.HN20FEB2023 WHERE AccountStatus='InActive'
UNION
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, '21' InActive_Date  FROM OBRM.DBO.HN21FEB2023 WHERE AccountStatus='InActive'
UNION
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, '22' InActive_Date  FROM OBRM.DBO.HN22FEB2023 WHERE AccountStatus='InActive'
)X


SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry,InActive_Date,
Row_Number()OVER(Partition By STB ORDER BY STB,InActive_Date) As Rnk INTO EDW.DBO.INACTIVE_18_19_20_21_22DUU
FROM EDW.DBO.INACTIVE_18_19_20_21_22D 



SELECT top 10* FROM EDW.DBO.INACTIVE_18_19_20_21_22DUU

SELECT X8.SState,X8.STB,X8.VC, X8.STB_Activation_Date, X8.AccountStatus, X8.BoxType, X8.Base_Expiry,X8.InActive_Date,X8.A19STATUS,
       X8.A20STATUS,X8.A21STATUS,X8.A22STATUS INTO EDW.DBO.INACTIVE_18_19_20_21_22DUU_STATUS
FROM
(
SELECT X6.SState,X6.STB,X6.VC, X6.STB_Activation_Date, X6.AccountStatus, X6.BoxType, X6.Base_Expiry,X6.InActive_Date,X6.A19STATUS,
       X6.A20STATUS,X6.A21STATUS,X7.A22STATUS
FROM
(
SELECT X4.SState,X4.STB, X4.VC, X4.STB_Activation_Date, X4.AccountStatus, X4.BoxType, X4.Base_Expiry,X4.InActive_Date, X4.A19STATUS,X4.A20STATUS,X5.A21STATUS 
FROM
(
SELECT X2.SState,X2.STB, X2.VC, X2.STB_Activation_Date, X2.AccountStatus, X2.BoxType, X2.Base_Expiry,X2.InActive_Date,X2.A19STATUS,X3.A20STATUS 
FROM
(
SELECT X.SState,X.STB, X.VC, X.STB_Activation_Date, X.AccountStatus, X.BoxType, X.Base_Expiry,X.InActive_Date,X1.A19STATUS 
FROM
(
SELECT SState,STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, InActive_Date  FROM EDW.DBO.INACTIVE_18_19_20_21_22DUU
)X
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A19STATUS  FROM OBRM.DBO.HN19FEB2023 WHERE AccountStatus='Active'
)X1 ON X.STB=X1.STB
)X2
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A20STATUS  FROM OBRM.DBO.HN20FEB2023 WHERE AccountStatus='Active'
)X3 ON X2.STB=X3.STB
)X4
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A21STATUS  FROM OBRM.DBO.HN21FEB2023 WHERE AccountStatus='Active'
)X5 ON X4.STB=X5.STB
)X6
LEFT OUTER JOIN
(
SELECT STB, AccountStatus A22STATUS  FROM OBRM.DBO.HN22FEB2023 WHERE AccountStatus='Active'
)X7 ON X6.STB = X7.STB
)X8 WHERE X8.A19STATUS='Active' OR X8.A20STATUS='Active' OR X8.A21STATUS='Active' OR X8.A22STATUS='Active'

SELECT SState, STB, VC, STB_Activation_Date, AccountStatus, BoxType, InActive_Date  FROM EDW.DBO.INACTIVE_18_19_20_21_22DUU


SELECT X8.SState, X8.STB, X8.VC, X8.STB_Activation_Date, X8.AccountStatus, X8.BoxType, X8.Base_Expiry, X8.InActive_Date,
       X8.P19, X8.P20, X8.P21, X8.P22,X9.P23 INTO INACTIVE_18_19_20_21_22DUU_ALC_P19_P20_21_P22_P23
FROM
(
SELECT X6.SState, X6.STB, X6.VC, X6.STB_Activation_Date, X6.AccountStatus, X6.BoxType, X6.Base_Expiry, X6.InActive_Date,
       X6.P19, X6.P20, X6.P21, X7.P22 
FROM
(
SELECT X4.SState, X4.STB, X4.VC, X4.STB_Activation_Date, X4.AccountStatus, X4.BoxType, X4.Base_Expiry, X4.InActive_Date,
       X4.P19, X4.P20, X5.P21
FROM
(
SELECT X2.SState, X2.STB, X2.VC, X2.STB_Activation_Date, X2.AccountStatus, X2.BoxType, X2.Base_Expiry, X2.InActive_Date,
       X2.P19, X3.P20
FROM
(
SELECT X.SState, X.STB, X.VC, X.STB_Activation_Date, X.AccountStatus, X.BoxType, X.Base_Expiry, X.InActive_Date,
       X1.P19
       
FROM
(
SELECT SState, STB, VC, STB_Activation_Date, AccountStatus, BoxType, Base_Expiry, InActive_Date  FROM EDW.DBO.INACTIVE_18_19_20_21_22DUU

)X
LEFT OUTER JOIN
(
SELECT DISTINCT STBID, 'Y' AS P19 FROM ALC.DBO.ALC19FEB2023 WHERE CASID in ('5','8','11','20','22','37','38','43','51','56','57','58','59','60','61','62','63','64','65','66','67','72','73','81','82','83','84','85','86','89','90','91','92','95','97','98','99','100','102','104','114','120','121','122','123','125','127','131','132','133','134','136','139','140','142','146','154','163','179','191','193','196','200','213','220','222','252','253','254','262','264','269','270','295','296','304','306','314','317','328','342','364','365','366','367','368','394','395','396','397','398','400','412','418','437','446','457','482','486','496','498','501','503','506','518','522','523','531','532','538','539','541','551','561','584','593','606','625','642','643','644','647','676','679','684','690','691','694','729','732','733','735','741','744','747','752','761','772','790','791','792','794','799','802','805','806','807','816','879','892','898','934','950','951','953','955','960','961','962','966','975','980','982','985','987','988','1002','1003','1004','1005','1007','1008','1022','936','937','666','938','662','661','656','663','943','770','952','954','669','677','680','972','974','681','682','685','686','687','693','695','696','219','223','215','745','754','757','758','760','765','766','338','352','769','359','360','801','382','422','428','570','572','581','582','126','441','448','465','476','477','483','484','821','417','728','817','824','857','875','876','1000','1021','88','96','107','431','546','226','967','307','319','323','331','343','380','384','415','389','414','430','983','860','379','390','883','917','640','971','986','990','1010','1015')
)X1 ON X.STB=X1.STBID
)X2
LEFT OUTER JOIN
(
SELECT DISTINCT STBID, 'Y' AS P20 FROM ALC.DBO.ALC20FEB2023 WHERE CASID in ('5','8','11','20','22','37','38','43','51','56','57','58','59','60','61','62','63','64','65','66','67','72','73','81','82','83','84','85','86','89','90','91','92','95','97','98','99','100','102','104','114','120','121','122','123','125','127','131','132','133','134','136','139','140','142','146','154','163','179','191','193','196','200','213','220','222','252','253','254','262','264','269','270','295','296','304','306','314','317','328','342','364','365','366','367','368','394','395','396','397','398','400','412','418','437','446','457','482','486','496','498','501','503','506','518','522','523','531','532','538','539','541','551','561','584','593','606','625','642','643','644','647','676','679','684','690','691','694','729','732','733','735','741','744','747','752','761','772','790','791','792','794','799','802','805','806','807','816','879','892','898','934','950','951','953','955','960','961','962','966','975','980','982','985','987','988','1002','1003','1004','1005','1007','1008','1022','936','937','666','938','662','661','656','663','943','770','952','954','669','677','680','972','974','681','682','685','686','687','693','695','696','219','223','215','745','754','757','758','760','765','766','338','352','769','359','360','801','382','422','428','570','572','581','582','126','441','448','465','476','477','483','484','821','417','728','817','824','857','875','876','1000','1021','88','96','107','431','546','226','967','307','319','323','331','343','380','384','415','389','414','430','983','860','379','390','883','917','640','971','986','990','1010','1015')
)X3 ON X2.STB = X3.STBID
)X4
LEFT OUTER JOIN
(
SELECT DISTINCT STBID, 'Y' AS P21 FROM ALC.DBO.ALC21FEB2023 WHERE CASID in ('5','8','11','20','22','37','38','43','51','56','57','58','59','60','61','62','63','64','65','66','67','72','73','81','82','83','84','85','86','89','90','91','92','95','97','98','99','100','102','104','114','120','121','122','123','125','127','131','132','133','134','136','139','140','142','146','154','163','179','191','193','196','200','213','220','222','252','253','254','262','264','269','270','295','296','304','306','314','317','328','342','364','365','366','367','368','394','395','396','397','398','400','412','418','437','446','457','482','486','496','498','501','503','506','518','522','523','531','532','538','539','541','551','561','584','593','606','625','642','643','644','647','676','679','684','690','691','694','729','732','733','735','741','744','747','752','761','772','790','791','792','794','799','802','805','806','807','816','879','892','898','934','950','951','953','955','960','961','962','966','975','980','982','985','987','988','1002','1003','1004','1005','1007','1008','1022','936','937','666','938','662','661','656','663','943','770','952','954','669','677','680','972','974','681','682','685','686','687','693','695','696','219','223','215','745','754','757','758','760','765','766','338','352','769','359','360','801','382','422','428','570','572','581','582','126','441','448','465','476','477','483','484','821','417','728','817','824','857','875','876','1000','1021','88','96','107','431','546','226','967','307','319','323','331','343','380','384','415','389','414','430','983','860','379','390','883','917','640','971','986','990','1010','1015')
)X5 ON X4.STB = X5.STBID
)X6
LEFT OUTER JOIN
(
SELECT DISTINCT STBID, 'Y' AS P22 FROM ALC.DBO.ALC22FEB2023 WHERE CASID in ('5','8','11','20','22','37','38','43','51','56','57','58','59','60','61','62','63','64','65','66','67','72','73','81','82','83','84','85','86','89','90','91','92','95','97','98','99','100','102','104','114','120','121','122','123','125','127','131','132','133','134','136','139','140','142','146','154','163','179','191','193','196','200','213','220','222','252','253','254','262','264','269','270','295','296','304','306','314','317','328','342','364','365','366','367','368','394','395','396','397','398','400','412','418','437','446','457','482','486','496','498','501','503','506','518','522','523','531','532','538','539','541','551','561','584','593','606','625','642','643','644','647','676','679','684','690','691','694','729','732','733','735','741','744','747','752','761','772','790','791','792','794','799','802','805','806','807','816','879','892','898','934','950','951','953','955','960','961','962','966','975','980','982','985','987','988','1002','1003','1004','1005','1007','1008','1022','936','937','666','938','662','661','656','663','943','770','952','954','669','677','680','972','974','681','682','685','686','687','693','695','696','219','223','215','745','754','757','758','760','765','766','338','352','769','359','360','801','382','422','428','570','572','581','582','126','441','448','465','476','477','483','484','821','417','728','817','824','857','875','876','1000','1021','88','96','107','431','546','226','967','307','319','323','331','343','380','384','415','389','414','430','983','860','379','390','883','917','640','971','986','990','1010','1015')
)X7 ON X6.STB = X7.STBID
)X8
LEFT OUTER JOIN
(
SELECT DISTINCT STBID, 'Y' AS P23 FROM ALC.DBO.ALC23FEB2023 WHERE CASID in ('5','8','11','20','22','37','38','43','51','56','57','58','59','60','61','62','63','64','65','66','67','72','73','81','82','83','84','85','86','89','90','91','92','95','97','98','99','100','102','104','114','120','121','122','123','125','127','131','132','133','134','136','139','140','142','146','154','163','179','191','193','196','200','213','220','222','252','253','254','262','264','269','270','295','296','304','306','314','317','328','342','364','365','366','367','368','394','395','396','397','398','400','412','418','437','446','457','482','486','496','498','501','503','506','518','522','523','531','532','538','539','541','551','561','584','593','606','625','642','643','644','647','676','679','684','690','691','694','729','732','733','735','741','744','747','752','761','772','790','791','792','794','799','802','805','806','807','816','879','892','898','934','950','951','953','955','960','961','962','966','975','980','982','985','987','988','1002','1003','1004','1005','1007','1008','1022','936','937','666','938','662','661','656','663','943','770','952','954','669','677','680','972','974','681','682','685','686','687','693','695','696','219','223','215','745','754','757','758','760','765','766','338','352','769','359','360','801','382','422','428','570','572','581','582','126','441','448','465','476','477','483','484','821','417','728','817','824','857','875','876','1000','1021','88','96','107','431','546','226','967','307','319','323','331','343','380','384','415','389','414','430','983','860','379','390','883','917','640','971','986','990','1010','1015')
)X9 ON X8.STB = X9.STBID



SELECT * FROM master.DBO.INACTIVE_18_19_20_21_22DUU_ALC_P19_P20_21_P22_P23 WHERE P19='Y' OR P20='Y' OR P21='Y' OR P22='Y' OR P23='Y'


SELECT TOP 10* FROM edw.dbo.INACTIVE_18_19_20_21_22DUU_ALC

SELECT InActive_Date, count(VC)  subs FROM edw.dbo.INACTIVE_18_19_20_21_22DUU_ALC GROUP BY InActive_Date



SELECT X.AccountNo, X.STBID, X.SIMID,  X.LCOCODE, X.BillingEntity, X.PlanName, X.PLAN_POID
FROM
(
SELECT AccountNo, STBID, SIMID,  LCOCODE, BillingEntity, PlanName, PLAN_POID FROM ALC.DBO.ALC19FEB2023
UNION
SELECT AccountNo, STBID, SIMID,  LCOCODE, BillingEntity, PlanName, PLAN_POID FROM ALC.DBO.ALC20FEB2023
UNION
SELECT AccountNo, STBID, SIMID,  LCOCODE, BillingEntity, PlanName, PLAN_POID FROM ALC.DBO.ALC21FEB2023
UNION
SELECT AccountNo, STBID, SIMID,  LCOCODE, BillingEntity, PlanName, PLAN_POID FROM ALC.DBO.ALC22FEB2023
UNION
SELECT AccountNo, STBID, SIMID,  LCOCODE, BillingEntity, PlanName, PLAN_POID FROM ALC.DBO.ALC23FEB2023
)X
      WHERE X.SIMID IN (SELECT DISTINCT VC FROM master.DBO.INACTIVE_18_19_20_21_22DUU_ALC_P19_P20_21_P22_P23 
	                           WHERE (P19='Y' OR P20='Y' OR P21='Y' OR P22='Y' OR P23='Y') AND InActive_Date='22') 
	  GROUP BY X.AccountNo, X.STBID, X.SIMID,  X.LCOCODE, X.BillingEntity, X.PlanName, X.PLAN_POID

