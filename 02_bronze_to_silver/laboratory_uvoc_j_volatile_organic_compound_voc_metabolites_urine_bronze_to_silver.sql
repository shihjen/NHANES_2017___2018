CREATE OR REPLACE TABLE nhanes_2017___2018.laboratory_silver.volatile_organic_compound_voc_metabolites_urine AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    WTSA2YR AS Subsample_A_Weights,
    URX2MH AS 2_Methylhippuric_Acid_ng_mL,
    CASE 
        WHEN URD2MHLC = 0 THEN "At or above detection limit"
        WHEN URD2MHLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 2_Methylhippuric_Acid_Comment_Code,
    URX34M AS 3_Methipurc_Acid_and_4_Methipurc_Acid_ng_mL,
    CASE 
        WHEN URD34MLC = 0 THEN "At or above detection limit"
        WHEN URD34MLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 3_Methipurc_Acid_and_4_Methipurc_Acid_Comment_Code,
    URXAAM AS N_Ace_S_2_Carbamoylethyl_L_cys_ng_mL,
    CASE 
        WHEN URDAAMLC = 0 THEN "At or above detection limit"
        WHEN URDAAMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_2_Carbamoylethyl_L_cys_Comment_Code,
    URXAMC AS N_Ace_S_N_Methlcarbamoyl_L_Cys_ng_mL,
    CASE 
        WHEN URDAMCLC = 0 THEN "At or above detection limit"
        WHEN URDAMCLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_N_Methlcarbamoyl_L_Cys_Comment_Code,
    URXATC AS 2_Amnothiazolne_4_Carbxylic_Acid_ng_mL,
    CASE 
        WHEN URDATCLC = 0 THEN "At or above detection limit"
        WHEN URDATCLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 2_Amnothiazolne_4_Carbxylic_Acid_Comment_Code,
    URXBMA AS N_Acetyl_S_Benzyl_L_Cysteine_ng_mL,
    CASE  
        WHEN URDBMALC = 0 THEN "At or above detection limit"
        WHEN URDBMALC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Acetyl_S_Benzyl_L_Cysteine_Comment_Code,
    URXBPM AS N_Acetyl_S_N_Propyl_L_Cysteine_ng_mL,
    CASE  
        WHEN URDBPMLC = 0 THEN "At or above detection limit"
        WHEN URDBPMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Acetyl_S_N_Propyl_L_Cysteine_Comment_Code,
    URXCEM AS N_Acetyl_S_2_Carbxyethyl_L_Cys_ng_mL,
    CASE  
        WHEN URDCEMLC = 0 THEN "At or above detection limit"
        WHEN URDCEMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Acetyl_S_2_Carbxyethyl_L_Cys_Comment_Code,
    URXCYHA AS CYHA_Cysteine_ng_mL,
    CASE  
        WHEN URDCYALC = 0 THEN "At or above detection limit"
        WHEN URDCYALC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS CYHA_Cysteine_Comment_Code,
    URXCYM AS N_Acetyl_S_2_Cyanoethyl_L_Cyst_ng_mL,
    CASE  
        WHEN URDCYMLC = 0 THEN "At or above detection limit"
        WHEN URDCYMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Acetyl_S_2_Cyanoethyl_L_Cyst_Comment_Code,
    URXDHB AS N_Ace_S_3_4_Dihidxybutl_L_Cys_ng_mL,
    CASE  
        WHEN URDDHBLC = 0 THEN "At or above detection limit"
        WHEN URDDHBLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_3_4_Dihidxybutl_L_Cys_Comment_Code,
    URXGAM AS N_Ac_S_2_Carbmo_2_Hydxel_L_Cys_ng_mL,
    CASE  
        WHEN URDGAMLC = 0 THEN "At or above detection limit"
        WHEN URDGAMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ac_S_2_Carbmo_2_Hydxel_L_Cys_Comment_Code,
    URXHEM AS N_Ace_S_2_Hydroxyethyl_L_Cys_ng_mL,
    CASE  
        WHEN URDHEMLC = 0 THEN "At or above detection limit"
        WHEN URDHEMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_2_Hydroxyethyl_L_Cys_Comment_Code,
    URXHP2 AS N_Ace_S_2_Hydroxypropyl_L_Cys_ng_mL,
    CASE  
        WHEN URDHP2LC = 0 THEN "At or above detection limit"
        WHEN URDHP2LC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_2_Hydroxypropyl_L_Cys_Comment_Code,
    URXHPM AS N_Ace_S_3_Hydroxypropyl_L_Cys_ng_mL,
    CASE  
        WHEN URDHPMLC = 0 THEN "At or above detection limit"
        WHEN URDHPMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_3_Hydroxypropyl_L_Cys_Comment_Code,
    URXIPM3 AS IPM3_Cysteine_ng_mL,
    CASE  
        WHEN URDPM3LC = 0 THEN "At or above detection limit"
        WHEN URDPM3LC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS IPM3_Cysteine_Comment_Code,
    URXMAD AS Mandelic_Acid_ng_mL,
    CASE  
        WHEN URDMADLC = 0 THEN "At or above detection limit"
        WHEN URDMADLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Mandelic_Acid_Comment_Code,
    URXMB3 AS N_A_S_4_Hydrxy_2_Butenyl_L_Cys_ng_mL,
    CASE  
        WHEN URDMB3LC = 0 THEN "At or above detection limit"
        WHEN URDMB3LC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_A_S_4_Hydrxy_2_Butenyl_L_Cys_Comment_Code,
    URXPHE AS N_Ace_S_Phenl_2_Hydxyetl_L_Cys_ng_mL,
    CASE  
        WHEN URDPHELC = 0 THEN "At or above detection limit"
        WHEN URDPHELC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_Ace_S_Phenl_2_Hydxyetl_L_Cys_Comment_Code,
    URXPHG AS Phenylglyoxylic_Acid_ng_mL,
    CASE  
        WHEN URDPHGLC = 0 THEN "At or above detection limit"
        WHEN URDPHGLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS Phenylglyoxylic_Acid_Comment_Code,
    URXPMM AS N_A_S_3_Hydrxprpl_1_Metl_L_Cys_ng_mL,
    CASE  
        WHEN URDPMMLC = 0 THEN "At or above detection limit"
        WHEN URDPMMLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS N_A_S_3_Hydrxprpl_1_Metl_L_Cys_Comment_Code,
    URXTTC AS 2_Thioxothiazolidine_4_Carboxylic_Acid,
    CASE  
        WHEN URDTTCLC = 0 THEN "At or above detection limit"
        WHEN URDTTCLC = 1 THEN "Below lower detection limit"
        ELSE "Missing"
    END AS 2_Thioxothiazolidine_4_Carboxylic_Acid_Comment_Code
FROM nhanes_2017___2018.nhanes_bronze.uvoc_j
;