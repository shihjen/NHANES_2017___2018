CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.early_childhood AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE
        WHEN ECD010 BETWEEN 15 AND 44 THEN TRY_CAST(ECD010 AS STRING)
        WHEN ECD010 = 14 THEN "14 years or younger"
        WHEN ECD010 = 45 THEN "45 years or older"
        WHEN ECD010 = 7777 THEN "Refused"
        WHEN ECD010 = 9999 THEN "Don't know"
        ELSE "Missing"
    END AS Mother_Age_When_Born,
    CASE ECQ020
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Mother_Smoked_When_Pregnant,
    CASE
        WHEN ECD070A BETWEEN 4 AND 10 THEN TRY_CAST(ECD070A AS STRING)
        WHEN ECD070A = 3 THEN "3 pounds or less"
        WHEN ECD070A = 11 THEN "11 pounds or more"
        WHEN ECD070A = 7777 THEN "Refused"
        WHEN ECD070A = 9999 THEN "Don't know"
        ELSE "Missing"
    END AS Weight_At_Birth_Pounds,
    CASE
        WHEN ECD070B BETWEEN 0 AND 15 THEN TRY_CAST(ECD070B AS STRING)
        WHEN ECD070B = 7777 THEN "Refused"
        WHEN ECD070B = 9999 THEN "Don't know"
        ELSE "Missing"
    END AS Weight_At_Birth_Ounces,
    CASE
        WHEN ECQ080 = 1 THEN "More than 5-1/2 lbs. (2500 g)"
        WHEN ECQ080 = 2 THEN "Less than 5-1/2 lbs. (2500 g)"
        WHEN ECQ080 = 7 THEN "Refused"
        WHEN ECQ080 = 9 THEN "Don't know"
        ELSE "Missing"
    END AS Weight_More_Less_Than_5_5_lbs,
    CASE
        WHEN ECQ090 = 1 THEN "More than 9 lbs. (4100 g)"
        WHEN ECQ090 = 2 THEN "Less than 9 lbs. (4100 g)"
        WHEN ECQ090 = 7 THEN "Refused"
        WHEN ECQ090 = 9 THEN "	Don't know"
        ELSE "Missing"
    END AS Weight_More_Less_Than_9_lbs,
    CASE WHQ030E
        WHEN 1 THEN "Overweight"
        WHEN 2 THEN "Underweight"
        WHEN 3 THEN "About the right weight"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Do_You_Consider_Your_Child_Weight,
    CASE MCQ080E
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Your_Child_Was_Overweight,
    CASE ECQ150
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Help_Your_Child_Control_Weight
FROM nhanes_2017___2018.nhanes_bronze.ecq_j
;