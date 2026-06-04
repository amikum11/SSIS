use COLLECTION
DECLARE @RDate date Set @RDate =  '2023-12-11'
SELECT LCO_CODE, SUM( CASE WHEN ((CAST(TRANDATETIME AS DATE)=@RDate)  AND ((RECEIPT_TYPE <>'Adjustment_CRDR' ) or (RECEIPT_TYPE ='Adjustment_CRDR' and CANCELREASON IN ('Collection Adjustment')))) THEN CAST(AMOUNT AS numeric(18,2)) ELSE 0 END) COLLECTION_SUB,
       SUM( CASE WHEN ((CAST(TRANDATETIME AS DATE)=@RDate)  AND ((RECEIPT_TYPE ='Adjustment_CRDR' ) and (RECEIPT_TYPE ='Adjustment_CRDR' and CANCELREASON Not IN ('Collection Adjustment')))) THEN CAST(AMOUNT AS numeric(18,2)) ELSE 0 END) ADJUSTMENT
       FROM COLLECTION.DBO.MCRDEC2023 group by LCO_CODE
	   
	    
       WHERE ((CAST(TRANDATETIME AS DATE)=@RDate)  AND ((RECEIPT_TYPE <>'Adjustment_CRDR' ) or (RECEIPT_TYPE ='Adjustment_CRDR' and CANCELREASON IN ('Collection Adjustment')))) GROUP BY LCO_Code
DECLARE @RDate date Set @RDate =  '2023-12-11'
SELECT SUM(CAST(AMOUNT AS numeric(18,2))) Adjustment 
       FROM COLLECTION.DBO.MCRDEC2023 
	   WHERE ((CAST(TRANDATETIME AS DATE)=@RDate)  AND ((RECEIPT_TYPE ='Adjustment_CRDR' ) and (RECEIPT_TYPE ='Adjustment_CRDR' and CANCELREASON Not IN ('Collection Adjustment')))) 

select LCO_CODE, sum(CAST(AMOUNT AS numeric(18,2)))  Collect_Activation from COLLECTION.dbo.mcr_activation_dec2023 where (CAST(TRANDATETIME AS DATE)=@RDate) GROUP BY LCO_CODE
