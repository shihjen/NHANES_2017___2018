CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.smoking_household_smokers AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE SMD460
        WHEN 0 THEN "No one in houseold is a smoker"
        WHEN 1 THEN "1 household member is a smoker"
        WHEN 2 THEN "2 household members are smokers"
        WHEN 3 THEN "3 or more household members are smokers"
        WHEN 777 THEN "Refused"
        WHEN 999 THEN "Don't know"
        ELSE "Missing"
    END AS No_Of_People_Who_Live_Here_Smoke_Tobacco,
    CASE SMD470
        WHEN 0 THEN "No one smokes inside the house"
        WHEN 1 THEN "1 household member smokes inside the house"
        WHEN 2 THEN "2 household members smoke inside the house"
        WHEN 3 THEN "3 or more household members smoke inside the house"
        WHEN 777 THEN "Refused"
        WHEN 999 THEN "Don't know"
        ELSE "Missing"
    END AS No_Of_People_Who_Smoke_Inside_This_Home,
    CASE
        WHEN SMD480 BETWEEN 0 AND 7 THEN TRY_CAST(SMD480 AS STRING)
        WHEN SMD480 = 77 THEN "Refused"
        WHEN SMD480 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS In_Past_Week_No_Days_Person_Smoked_Inside
FROM nhanes_2017___2018.nhanes_bronze.smqfam_j
;