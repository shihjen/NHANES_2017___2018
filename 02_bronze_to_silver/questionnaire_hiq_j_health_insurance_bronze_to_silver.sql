CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.health_insurance AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE HIQ011
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Covered_By_Health_Insurance,
    CASE HIQ031A
        WHEN 14 THEN "Covered by private insurance"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Covered_By_Private_Insurance,
    CASE HIQ031B
        WHEN 15 THEN "Covered by Medicare"
        ELSE "Missing"
    END AS Covered_By_Medicare,
    CASE HIQ031C
        WHEN 16 THEN "Covered by Medi-Gap"
        ELSE "Missing"
    END AS Covered_By_Medi_Gap,
    CASE HIQ031D
        WHEN 17 THEN "Covered by Medicaid"
        ELSE "Missing"
    END AS Covered_By_Medicaid,
    CASE HIQ031E
        WHEN 18 THEN "Covered by CHIP"
        ELSE "Missing"
    END AS Covered_By_CHIP,
    CASE HIQ031F
        WHEN 19 THEN "Covered by military health care"
        ELSE "Missing"
    END AS Covered_By_Military_Health_Care,
    CASE HIQ031H
        WHEN 21 THEN "Covered by state-sponsored health plan"
        ELSE "Missing"
    END AS Covered_By_State_Sponsored_Health_Plan,
    CASE HIQ031I
        WHEN 22 THEN "Covered by other government insurance"
        ELSE "Missing"
    END AS Covered_By_Other_Government_Insurance,
    CASE HIQ031J
        WHEN 23 THEN "Covered by single service plan"
        ELSE "Missing"
    END AS Covered_By_Single_Service_Plan,
    CASE HIQ031AA
        WHEN 40 THEN "No coverage of any type"
        ELSE "Missing"
    END AS No_Coverage_Of_Any_Type,
    CASE HIQ260
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Have_Medicare,
    CASE HIQ105
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        ELSE "Missing"
    END AS Insurance_Card_Available_Or_Not,
    CASE HIQ270
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Do_Plans_Cover_Prescriptions,
    CASE HIQ210
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Time_When_No_Insurance_In_Past_Year
FROM nhanes_2017___2018.nhanes_bronze.hiq_j
;