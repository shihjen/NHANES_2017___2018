CREATE OR REPLACE TABLE nhanes_2017___2018.laboratory_silver.volatile_organic_compound_voc_metabolites_benzene_and_methylating_agent_biomarkers_urine_surplus AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    WTSSAJ2Y AS Surplus_Specimen_A_17_18_2year_Weights,
    SSPPMA AS PPMA_ng_mL,
    CASE
        WHEN SSPPMALC = 0 THEN "At or above detection limit"
        WHEN SSPPMALC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS PPMA_Comment_Code,
    SSMMAC AS N_Acetyl_S_Methyl_L_Cysteine_ng_mL,
    CASE
        WHEN SSMMACLC = 0 THEN "At or above detection limit"
        WHEN SSMMACLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Acetyl_S_Methyl_L_Cysteine_Comment_Code
FROM nhanes_2017___2018.nhanes_bronze.ssuvcm_j
;