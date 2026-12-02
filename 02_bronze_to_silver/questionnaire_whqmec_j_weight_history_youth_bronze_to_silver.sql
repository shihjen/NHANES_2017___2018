CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.weight_history_youth AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE WHQ030M
        WHEN 1 THEN "Fat or overweight"
        WHEN 2 THEN "Too thin"
        WHEN 3 THEN "About the right weight"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Do_You_Consider_Your_Weight,
    CASE WHQ500
        WHEN 1 THEN "Lose weight"
        WHEN 2 THEN "Gain weight"
        WHEN 3 THEN "Stay the same weight"
        WHEN 4 THEN "Not trying to do anything about your weight"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Trying_To_Do_About_Weight,
    CASE WHQ520
        WHEN 1 THEN "Never"
        WHEN 2 THEN "Sometimes"
        WHEN 3 THEN "A lot"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Often_Trie_To_Lose_Weight
FROM nhanes_2017___2018.nhanes_bronze.whqmec_j
;