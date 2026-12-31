CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.smoking_secondhand_smoke_exposure AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE SMQ856
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Worked_At_Job_Not_At_Home,
    CASE SMQ858
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_At_Job_Someone_Smoked_Indoors,
    CASE SMQ860
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Spent_Time_In_A_Restaurant,
    CASE SMQ862
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_At_Rest_Someone_Smoked_Indoors,
    CASE SMQ866
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Spent_Time_In_A_Bar,
    CASE SMQ868
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_In_Bar_Someone_Smoked_Indoors,
    CASE SMQ870
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Rode_In_A_Car,
    CASE SMQ872
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Someone_Smoked_In_Car,
    CASE SMQ874
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Spent_Time_In_Another_Home,
    CASE SMQ876
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_In_Home_Someone_Smoked_Indoors,
    CASE SMQ878
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_In_Other_Indoor_Area,
    CASE SMQ880
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_In_Other_Indoor_Someone_Smoked,
    CASE SMQ940
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Last_7d_Someone_Used_E_Cigs_Indoors,
    CASE SMAQUEX
        WHEN 1 THEN "MEC CAPI Youth (12 - 17 Yrs.)"
        WHEN 2 THEN "Household CAPI Adults (18+ Yrs.)"
        WHEN 3 THEN "Household CAPI Youth (0 - 11 Yrs.)"
        ELSE "Missing"
    END AS Questionnaire_Mode_Flag
FROM nhanes_2017___2018.nhanes_bronze.smqshs_j
;