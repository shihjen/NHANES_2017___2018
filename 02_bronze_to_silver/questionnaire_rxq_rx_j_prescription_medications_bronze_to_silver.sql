CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.prescription_medications AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE RXDUSE
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Taken_Prescription_Medicine_Past_Month,
    CASE
        WHEN RXDDRUG = "55555" THEN "Unknown"
        WHEN RXDDRUG = "77777" THEN "Refused"
        WHEN RXDDRUG = "99999" THEN "Unknown"
        ELSE RXDDRUG
    END AS Generic_Drug_Name,
    RXDDRGID AS Generic_Drug_Code,
    CASE RXQSEEN
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 3 THEN "Only pharmacy print out seen"
        ELSE "Missing"
    END AS Medicine_Container_Seen_By_Interviewer,
    CASE
        WHEN RXDDAYS = "77777" THEN "Refused"
        WHEN RXDDAYS = "99999" THEN "Don't know"
        ELSE CAST(RXDDAYS AS STRING)
    END AS Number_Of_Days_Taken_Medicine,
    CASE
        WHEN RXDRSC1 = "55555" THEN "Unknown"
        WHEN RXDRSC1 = "77777" THEN "Refused"
        WHEN RXDRSC1 = "99999" THEN "Don't know"
        ELSE RXDRSC1
    END AS ICD10CM_Code_1,
    RXDRSC2 AS ICD10CM_Code_2,
    RXDRSC3 AS ICD10CM_Code_3,
    RXDRSD1 AS ICD10CM_Code_1_Description,
    RXDRSD2 AS ICD10CM_Code_2_Description,
    RXDRSD3 AS ICD10CM_Code_3_Description,
    RXDCOUNT AS Number_Of_Prescription_Medicines_Taken
FROM nhanes_2017___2018.nhanes_bronze.rxq_rx_j
;