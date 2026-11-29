CREATE OR REPLACE TABLE nhanes_2017___2018.laboratory_silver.pyrethroids_herbicides_and_organophosphorus_metabolites_urine AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    WTSB2YR AS Environmental_Subsample_B_Weights,
    URX24D AS 2_4_D_ug_L,
    CASE URD24DLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 2_4_D_Comment_Code,
    URXCPM AS 3_5_6_Trichloropyridinol_ug_L,
    CASE URDCPMLC 
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 3_5_6_Trichloropyridinol_Comment_Code,
    URX4FP AS 4_Fluoro_3_Phenoxy_Benzoic_Acid_ug_L,
    CASE URD4FPLC 
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 4_Fluoro_3_Phenoxy_Benzoic_Acid_Comment_Code,
    URXOPM AS 3_Phenoxybenzoic_Acid_ug_L,
    CASE URDOPMLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 3_Phenoxybenzoic_Acid_Comment_Code,
    URXOXY AS Oxypyrimidine_ug_L,
    CASE URDOXYLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Oxypyrimidine_Comment_Code,
    URXPAR AS Para_Nitrophenol_ug_L,
    CASE URDPARLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Para_Nitrophenol_Comment_Code,
    URXTCC AS Dichlorovnl_Dimeth_Prop_Carboacid_ug_L,
    CASE URDTCCLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Dichlorovnl_Dimeth_Prop_Carboacid_Comment_Code,
    URXMAL AS Malathion_Diacid,
    CASE URDMALLC
        WHEN 0 THEN "At or above detection limit"
        WHEN 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Malathion_Diacid_Comment_Code
FROM nhanes_2017___2018.nhanes_bronze.uphopm_j
;