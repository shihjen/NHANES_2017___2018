CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.oral_health_recommendation_of_care AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE OHDEXSTS
        WHEN 1 THEN "Complete"
        WHEN 2 THEN "Partial"
        WHEN 3 THEN "Not Done"
        ELSE "Missing"
    END AS Overall_Oral_Health_Exam_Status,
    CASE OHDRCSTS
        WHEN 1 THEN "Complete"
        WHEN 2 THEN "Partial"
        WHEN 3 THEN "Not Done"
        ELSE "Missing"
    END AS Recommendation_Care_Status_Code,
    CASE OHAREC
        WHEN 1 THEN "See a dentist immediately"
        WHEN 2 THEN "See a dentist within the next 2 weeks"
        WHEN 3 THEN "See a dentist at your earliest convenience"
        WHEN 4 THEN "Continue your regular routine care"
        ELSE "Missing"
    END AS Overall_Recommendation_For_Care,
    CASE OHAROCDT
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Decayed_Teeth,
    CASE OHAROCGP
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Gum_Disease_Problem,
    CASE OHAROCOH
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Oral_Hygiene,
    CASE OHAROCCI
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Impression_Of_Soft_Tissue_Condition,
    CASE OHAROCDE
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Denture_Partial_Denture_Plates,
    CASE OHARNF
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS No_Significant_Findings,
    CASE OHAROTH
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Some_Other_Finding_Specify_W_Referral,
    CASE OHAPOS
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Was_Participant_Exam_Position_Recumbent
FROM nhanes_2017___2018.nhanes_bronze.ohxref_j
;