CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.consumer_behavior AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE
        WHEN CBD071 BETWEEN 0 AND 4285 THEN TRY_CAST(CBD071 AS STRING)
        WHEN CBD071 = 8400 THEN "8400 and over"
        WHEN CBD071 = 777777 THEN "Refused"
        WHEN CBD071 = 999999 THEN "Don't know"
        ELSE "Missing"
    END AS Money_Spent_At_Supermarket_Grocery_Store,
    CASE 
        WHEN CBD091 BETWEEN 0 AND 857 THEN TRY_CAST(CBD091 AS STRING)
        WHEN CBD091 = 8400 THEN "8400 and over"
        WHEN CBD091 = 777777 THEN "Refused"
        WHEN CBD091 = 999999 THEN "Don't know"
        ELSE "Missing"
    END AS Money_Spent_On_Nonfood_Items,
    CASE
        WHEN CBD111 BETWEEN 0 AND 3000 THEN TRY_CAST(CBD111 AS STRING)
        WHEN CBD111 = 8400 THEN "8400 and over"
        WHEN CBD111 = 777777 THEN "Refused"
        WHEN CBD111 = 999999 THEN "Don't know"
        ELSE "Missing"
    END AS Money_Spent_On_Food_At_Other_Stores,
    CASE
        WHEN CBD121 BETWEEN 0 AND 5200 THEN TRY_CAST(CBD121 AS STRING)
        WHEN CBD121 = 8400 THEN "8400 and over"
        WHEN CBD121 = 777777 THEN "Refused"
        WHEN CBD121 = 999999 THEN "Don't know"
        ELSE "Missing"
    END AS Money_Spent_On_Eating_Out,
    CASE
        WHEN CBD131 BETWEEN 0 AND 950 THEN TRY_CAST(CBD131 AS STRING)
        WHEN CBD131 = 8400 THEN "8400 and over"
        WHEN CBD131 = 777777 THEN "Refused"
        WHEN CBD131 = 999999 THEN "Don't know"
        ELSE "Missing"
    END AS Money_Spent_On_Carryout_Delivered_Foods
FROM nhanes_2017___2018.nhanes_bronze.cbq_j
;