CREATE OR REPLACE TABLE nhanes_2017___2018.laboratory_silver.urine_pregnancy_test AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE URXPREG 
        WHEN 1 THEN "Positive"
        WHEN 2 THEN "Negative"
        WHEN 3 THEN "Not Done"
        WHEN 4 THEN "Invalid"
        ELSE "Missing"
    END AS Urine_Pregnancy_Result
FROM nhanes_2017___2018.nhanes_bronze.ucpreg_j
;