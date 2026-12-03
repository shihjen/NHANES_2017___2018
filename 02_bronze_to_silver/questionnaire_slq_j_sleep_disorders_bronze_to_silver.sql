CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.sleep_disorders AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE
        WHEN SLQ300 = "77777" THEN NULL 
        WHEN SLQ300 = "99999" THEN NULL
        ELSE SLQ300  
    END AS Usual_Sleep_Time_On_Weekdays_Or_Workdays,
    CASE
        WHEN SLQ310 = "77777" THEN NULL 
        WHEN SLQ310 = "99999" THEN NULL
        ELSE SLQ310 
    END AS Usual_Wake_Time_On_Weekdays_Or_Workdays,
    SLD012 AS Sleep_Hours_Weekdays_Or_Workdays,
    CASE
        WHEN SLQ320 = "77777" THEN NULL 
        WHEN SLQ320 = "99999" THEN NULL
        ELSE SLQ320 
    END AS Usual_Sleep_Time_On_Weekends,
    CASE 
        WHEN SLQ330 = "77777" THEN NULL 
        WHEN SLQ330 = "99999" THEN NULL
        ELSE SLQ330 
    END AS Usual_Wake_Time_On_Weekends,
    SLD013 AS Sleep_Hours_Weekends,
    CASE SLQ030
        WHEN 0 THEN "Never"
        WHEN 1 THEN "Rarely - 1-2 nights a week"
        WHEN 2 THEN "Occasionally - 3-4 nights a week"
        WHEN 3 THEN "Frequently - 5 or more nights a week"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Often_Do_You_Snore,
    CASE SLQ040
        WHEN 0 THEN "Never"
        WHEN 1 THEN "Rarely - 1-2 nights a week"
        WHEN 2 THEN "Occasionally - 3-4 nights a week"
        WHEN 3 THEN "Frequently - 5 or more nights a week"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Often_Do_You_Snort_Or_Stop_Breathing,
    CASE SLQ050
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Ever_Told_Doctor_Had_Trouble_Sleeping,
    CASE SLQ120
        WHEN 0 THEN "Never"
        WHEN 1 THEN "Rarely - 1 time a month"
        WHEN 2 THEN "Sometimes - 2-4 times a month"
        WHEN 3 THEN "Often- 5-15 times a month"
        WHEN 4 THEN "Almost always - 16-30 times a month"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Often_Feel_Overl_Sleepy_During_Day
FROM nhanes_2017___2018.nhanes_bronze.slq_j
;