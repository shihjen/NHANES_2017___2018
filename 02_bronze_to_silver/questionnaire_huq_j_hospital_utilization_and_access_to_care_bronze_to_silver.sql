CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.hospital_utilization_and_access_to_care AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE HUQ010
        WHEN 1 THEN "Excellent"
        WHEN 2 THEN "Very good"
        WHEN 3 THEN "Good"
        WHEN 4 THEN "Fair"
        WHEN 5 THEN "Poor"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS General_Health_Condition,
    CASE HUQ020
        WHEN 1 THEN "Better"
        WHEN 2 THEN "Worse"
        WHEN 3 THEN "About the same"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Health_Now_Compared_With_1_Year_Ago,
    CASE HUQ030
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "There is no place"
        WHEN 3 THEN "There is more than one place"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Routine_Place_To_Go_For_Healthcare,
    CASE HUQ041
        WHEN 1 THEN "Clinic or health center"
        WHEN 2 THEN "Doctor's office or HMO"
        WHEN 3 THEN "Hospital emergency room"
        WHEN 4 THEN "Hospital outpatient department"
        WHEN 5 THEN "Some other place"
        WHEN 6 THEN "Doesn't go to one place most often"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Type_Place_Most_Often_Go_For_Healthcare,
    CASE HUQ051
        WHEN 0 THEN "None"
        WHEN 1 THEN "1"
        WHEN 2 THEN "2 to 3"
        WHEN 3 THEN "4 to 5"
        WHEN 4 THEN "6 to 7"
        WHEN 5 THEN "8 to 9"
        WHEN 6 THEN "10 to 12"
        WHEN 7 THEN "13 to 15"
        WHEN 8 THEN "16 or more"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS No_Times_Receive_Healthcare_Over_Past_Year,
    CASE HUQ061
        WHEN 1 THEN "6 months or less"
        WHEN 2 THEN "More than 6 months, but not more than 1 year ago"
        WHEN 3 THEN "More than 1 year, but not more than 2 years ago"
        WHEN 4 THEN "More than 2 years, but not more than 5 years ago"
        WHEN 5 THEN "More than 5 years ago"
        WHEN 6 THEN "Never"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Last_Healthcare_Visit,
    CASE HUQ071
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Overnight_Hospital_Patient_In_Last_Year,
    CASE
        WHEN HUD080 BETWEEN 1 AND 5 THEN TRY_CAST(HUD080 AS STRING)
        WHEN HUD080 = 77777 THEN "Refused"
        WHEN HUD080 = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS No_Times_Overnite_Hospital_Patient_Per_Last_Yr,
    CASE HUQ090
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Seen_Mental_Health_Professional_Per_Past_Yr
FROM nhanes_2017___2018.nhanes_bronze.huq_j
;