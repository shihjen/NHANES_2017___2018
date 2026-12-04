CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.physical_activity AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE PAQ605
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Vigorous_Work_Activity,
    CASE
        WHEN PAQ610 IN (77, 99) THEN NULL
        ELSE PAQ610
    END AS Number_Of_Days_Vigorous_Work,
    CASE
        WHEN PAD615 IN (7777, 9999) THEN NULL
        ELSE PAD615
    END AS Minutes_Vigorous_Intensity_Work,
    CASE PAQ620
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Moderate_Work_Activity,
    CASE
        WHEN PAQ625 IN(77, 99) THEN NULL
        ELSE PAQ625
    END AS Number_Of_Days_Moderate_Work,
    CASE 
        WHEN PAD630 IN (7777, 9999) THEN NULL
        ELSE PAD630
    END AS Minutes_Moderate_Intensity_Work,
    CASE PAQ635
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Walk_Or_Bicycle,
    CASE
        WHEN PAQ640 IN (77, 99) THEN NULL
        ELSE PAQ640
    END AS Number_Of_Days_Walk_Or_Bicycle,
    CASE 
        WHEN PAD645 IN (7777, 9999) THEN NULL
        ELSE PAD645
    END AS Minutes_Walk_Bicycle_For_Transportation,
    CASE PAQ650
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Vigorous_Recreational_Activities,
    CASE 
        WHEN PAQ655 IN(77, 99) THEN NULL
        ELSE PAQ655
    END AS Days_Vigorous_Recreational_Activities,
    CASE
        WHEN PAD660 IN (7777, 9999) THEN NULL
        ELSE PAD660
    END AS Minutes_Vigorous_Recreational_Activities,
    CASE PAQ665
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Moderate_Recreational_Activities,
    CASE
        WHEN PAQ670 IN (77,99) THEN NULL
        ELSE PAQ670
    END AS Days_Moderate_Recreational_Activities,
    CASE 
        WHEN PAD675 IN (7777, 9999) THEN NULL
        ELSE PAD675
    END AS Minutes_Moderate_Recreational_Activities,
    CASE
        WHEN PAD680 IN (7777, 9999) THEN NULL
        ELSE PAD680
    END AS Minutes_Sedentary_Activity
FROM nhanes_2017___2018.nhanes_bronze.paq_j
;