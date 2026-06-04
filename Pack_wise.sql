USE ALC
SELECT P.STATE, P.PlanName,P.B2BPrice,P.B2BPBKT, P.NCF, COUNT(P.STBID) AS CNT
FROM
(
SELECT AAA.STATE, AAA.PlanName,AAA.B2BPrice,AAA.B2BPBKT, AAA.STBID, CASE WHEN NCF.STBID IS NULL THEN 'NON-NCF' ELSE 'NCF'END NCF
FROM
(
SELECT AA.STATE, AA.PlanName,AA.STBID,AA.SIMID,AA.B2BPrice,  
                                                    CASE WHEN AA.B2BPrice IS NULL OR AA.B2BPrice = 0 THEN 'A ZERO'
                                                         WHEN AA.B2BPrice >0 AND AA.B2BPrice <=1 THEN 'B 0-1'
                                                             WHEN AA.B2BPrice >1 AND AA.B2BPrice <=2 THEN 'C 1-2'
                                                             WHEN AA.B2BPrice >2 AND AA.B2BPrice <=3 THEN 'D 2-3'
                                                             WHEN AA.B2BPrice >3 AND AA.B2BPrice <=5 THEN 'E 3-5'
                                                             WHEN AA.B2BPrice >5 AND AA.B2BPrice <=10 THEN 'F 5-10'
                                                             WHEN AA.B2BPrice >10 AND AA.B2BPrice <=25 THEN 'G 10-25'
                                                             WHEN AA.B2BPrice >25 AND AA.B2BPrice <=50 THEN 'H 25-50'
                                                             WHEN AA.B2BPrice >50 AND AA.B2BPrice <=75 THEN 'I 50-75'
                                                             WHEN AA.B2BPrice >75 AND AA.B2BPrice <=100 THEN 'J 75-100'
                                                             WHEN AA.B2BPrice >100 AND AA.B2BPrice <=150 THEN 'K 100-150'
                                                             WHEN AA.B2BPrice >150 AND AA.B2BPrice <=250 THEN 'L 150-250'
                                                             ELSE 'M 250+' END B2BPBKT                                               
FROM
(
SELECT X.STBID,X.SIMID, X.STATE, X.LCOCODE, X.PlanName,YY.B2BPrice
FROM
(
SELECT Z2.STBID,Z2.SIMID, Z2.STATE, Z2.LCOCODE, Z2.PlanName
FROM
(
SELECT Z1.STBID,Z1.SIMID, Z1.STATE, Z1.LCOCODE, 'ALC' AS PlanName
FROM
(
SELECT Z.STBID,Z.SIMID, Z.STATE, Z.LCOCODE
FROM
(
SELECT DISTINCT STBID,SIMID,STATE, LCOCODE FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE <> 'DPO' AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE')
UNION ALL
SELECT DISTINCT STBID,SIMID,STATE, LCOCODE FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE ='DPO' AND ( PlanName like'BST%' OR PlanName like'DD%' ) AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE')
)Z
EXCEPT
SELECT DISTINCT  STBID,SIMID,STATE, LCOCODE FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE ='DPO' AND PlanName NOT like'BST%' AND PlanName NOT like'DD%' AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE') GROUP BY STBID,SIMID,STATE,LCOCODE
)Z1
UNION ALL
SELECT DISTINCT  STBID,SIMID, STATE, LCOCODE, MAX(PlanName) PlanName FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE ='DPO' AND PlanName NOT like'BST%' AND PlanName NOT like'DD%'   AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE') GROUP BY STBID,SIMID, STATE, LCOCODE
)Z2
)X
LEFT OUTER JOIN
(
SELECT Y.STBID,Y.SIMID, SUM(Y.B2BPrice) B2BPrice
FROM
(
SELECT STBID, SIMID, MAX(B2BPrice) B2BPrice FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE ='DPO' AND PlanName NOT like'BST%' AND PlanName NOT like'DD%'   AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE') GROUP BY STBID,SIMID
UNION ALL
SELECT STBID,SIMID, SUM(B2BPrice) AS B2Price FROM ALC1.DBO.ALC30APR2025  WHERE PACKAGE_TYPE <> 'DPO' AND PACKAGE_TYPE <> 'ADDON' AND (AlcStatus='ACTIVE' AND AccountStatus='ACTIVE') GROUP BY STBID,SIMID
)Y GROUP BY Y.STBID,Y.SIMID
)YY ON X.STBID=YY.STBID
)AA 
)AAA 
LEFT OUTER JOIN
(
SELECT STBID FROM PBI.DBO.NCF WHERE REPORT_DATE = '2025-04-30' GROUP BY STBID
)NCF ON AAA.STBID=NCF.STBID
)P GROUP BY P.STATE, P.PlanName,P.B2BPrice,P.B2BPBKT, P.NCF

