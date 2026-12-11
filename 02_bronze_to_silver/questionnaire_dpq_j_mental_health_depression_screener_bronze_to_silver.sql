CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.mental_health_depression_screener AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE DPQ010
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Have_Little_Interest_In_Doing_Things,
    CASE DPQ020
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Feeling_Down_Depressed_Or_Hopeless,
    CASE DPQ030
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Trouble_Sleeping_Or_Sleeping_Too_Much,
    CASE DPQ040
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Feeling_Tired_Or_Having_Little_Energy,
    CASE DPQ050
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Poor_Appetite_Or_Overeating,
    CASE DPQ060
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Feeling_Bad_About_Yourself,
    CASE DPQ070
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Trouble_Concentrating_On_Things,
    CASE DPQ080
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Moving_Or_Speaking_Slowly_Or_Too_Fast,
    CASE DPQ090
        WHEN 0 THEN "Not at all"
        WHEN 1 THEN "Several days"
        WHEN 2 THEN "More than half the days"
        WHEN 3 THEN "Nearly every day"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Thought_You_Would_Be_Better_Off_Dead,
    CASE DPQ100
        WHEN 0 THEN "Not at all difficult"
        WHEN 1 THEN "Somewhat difficult"
        WHEN 2 THEN "Very difficult"
        WHEN 3 THEN "Extremely difficult"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Difficulty_These_Problems_Have_Caused
FROM nhanes_2017___2018.nhanes_bronze.dpq_j
;