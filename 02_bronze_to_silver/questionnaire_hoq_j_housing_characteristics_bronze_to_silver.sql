CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.housing_characteristics AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE
        WHEN HOD050 < 13 THEN CAST(HOD050 AS STRING)
        WHEN HOD050 = 13 THEN "13 or More"
        WHEN HOD050 = 777 THEN "Refused"
        WHEN HOD050 = 999 THEN "Don't know"
        ELSE "Missing"
    END AS Number_Of_Rooms_In_Home,
    CASE HOQ065
        WHEN 1 THEN "Owned or being bought"
        WHEN 2 THEN "Rented"
        WHEN 3 THEN "Other arrangement"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Home_Owned_Bought_Rented_Other
FROM nhanes_2017___2018.nhanes_bronze.hoq_j
;