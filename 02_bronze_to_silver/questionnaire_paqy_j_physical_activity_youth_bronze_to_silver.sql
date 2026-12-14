CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.physical_activity_youth AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE PAQ706
        WHEN 0 THEN "0 days"
        WHEN 1 THEN "1 day"
        WHEN 2 THEN "2 days"
        WHEN 3 THEN "3 days"
        WHEN 4 THEN "4 days"
        WHEN 5 THEN "5 days"
        WHEN 6 THEN "6 days"
        WHEN 7 THEN "7 days"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Day_Physically_Active_At_Least_60_Min,
    CASE PAQ710
        WHEN 0 THEN "Less than 1 hour"
        WHEN 1 THEN "1 hour"
        WHEN 2 THEN "2 hours"
        WHEN 3 THEN "3 hours"
        WHEN 4 THEN "4 hours"
        WHEN 5 THEN "5 hours or more"
        WHEN 8 THEN "Don't watch TV or videos"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Hours_Watch_TV_Or_Videos_Past_30_Days,
    CASE PAQ715
        WHEN 0 THEN "Less than 1 hour"
        WHEN 1 THEN "1 hour"
        WHEN 2 THEN "2 hours"
        WHEN 3 THEN "3 hours"
        WHEN 4 THEN "4 hours"
        WHEN 5 THEN "5 hours or more"
        WHEN 8 THEN "Don't use a computer outside of school"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Hours_Use_Computer_Past_30_Days
FROM nhanes_2017___2018.nhanes_bronze.paqy_j
;