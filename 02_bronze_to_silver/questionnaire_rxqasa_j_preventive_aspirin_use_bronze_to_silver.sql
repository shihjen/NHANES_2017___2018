CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.preventive_aspirin_use AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE RXQ510
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Dr_Told_To_Take_Daily_Low_Dose_Aspirin,
    CASE RXQ515
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 3 THEN "Sometimes"
        WHEN 4 THEN "Stopped aspirin use due to side effects"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Followed_Advice_Took_Low_Dose_Aspirin,
    CASE RXQ520
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Taking_Low_Dose_Aspirin_On_Your_Own,
    CASE RXQ525G
        WHEN 1 THEN "One every day"
        WHEN 2 THEN "One every other day"
        WHEN 3 THEN "Another schedule"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Schedule_Frequency_Of_Aspirin_Use,
    RXQ525Q AS Another_ASA_Schedule_Number_Of_Doses,
    CASE RXQ525U
        WHEN 1 THEN "Per day"
        WHEN 2 THEN "Per week"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Another_ASA_Schedule_Frequency_Of_Doses,
    CASE
        WHEN RXD530 BETWEEN 10 AND 400 THEN TRY_CAST(RXD530 AS STRING)
        WHEN RXD530 = 500 THEN "500 mg or higher"
        WHEN RXD530 = 77777 THEN "Refused"
        WHEN RXD530 = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS Aspirin_Dose_In_Milligrams_mg
FROM nhanes_2017___2018.nhanes_bronze.rxqasa_j
;