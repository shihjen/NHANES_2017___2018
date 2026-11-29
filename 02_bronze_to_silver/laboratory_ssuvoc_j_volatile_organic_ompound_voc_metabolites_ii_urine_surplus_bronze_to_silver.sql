CREATE OR REPLACE TABLE nhanes_2017___2018.laboratory_silver.volatile_organic_ompound_voc_metabolites_ii_urine_surplus AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    WTSSAJ2Y AS Surplus_Specimen_A_17_18_2year_Weights,
    SSHMFA AS 5_Hydrxymthl_2_Furancrbxylc_Acid_ng_mL,
    CASE 
        WHEN SSHMFAL = 0 THEN "At or above detection limit"
        WHEN SSHMFAL = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 5_Hydrxymthl_2_Furancrbxylc_Acid_Comment_Code,
    SSHMFG AS 5_Hydroxymethyl_2_Furoylglycine_ng_mL,
    CASE
        WHEN SSHMFGL = 0 THEN "At or above detection limit"
        WHEN SSHMFGL = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 5_Hydroxymethyl_2_Furoylglycine_Comment_Code,
    SSMUCA AS Trans_Trans_Muconic_Acid_ng_mL,
    CASE
        WHEN SSMUCAL = 0 THEN "At or above detection limit"
        WHEN SSMUCAL = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Trans_Trans_Muconic_Acid_Comment_Code,
    SSN2FG AS N_2_Furoylglycine_ng_mL,
    CASE
        WHEN SSN2FGL = 0 THEN "At or above detection limit"
        WHEN SSN2FGL = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_2_Furoylglycine_Comment_Code,
    SSPHMA AS Phenylmercapturic_Acid_ng_mL,
    CASE
        WHEN SSPHMAL = 0 THEN "At or above detection limit"
        WHEN SSPHMAL = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Phenylmercapturic_Acid_Comment_Code
FROM nhanes_2017___2018.nhanes_bronze.ssuvoc_j
;