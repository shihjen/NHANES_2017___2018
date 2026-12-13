CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.smoking_cigarette_use AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE SMQ020
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Smoked_At_Least_100_Cigarettes_In_Life,
    CASE
        WHEN SMD030 BETWEEN 7 AND 76 THEN CONCAT(TRY_CAST(SMD030 AS STRING), " years old")
        WHEN SMD030 = 0 THEN "Never smoked cigarettes regularly"
        WHEN SMD030 = 777 THEN "Refused"
        WHEN SMD030 = 999 THEN "Don't know"
        ELSE "Missing"
    END AS Age_Started_Smoking_Cigarettes_Regularly,
    CASE SMQ040
        WHEN 1 THEN "Every day"
        WHEN 2 THEN "Some days"
        WHEN 3 THEN "Not at all"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Do_You_Now_Smoke_Cigarettes,
    CASE
        WHEN SMQ050Q BETWEEN 1 AND 71 THEN TRY_CAST(SMQ050Q AS STRING)
        WHEN SMQ050Q = 66666 THEN "50 years or more"
        WHEN SMQ050Q = 77777 THEN "Refused"
        WHEN SMQ050Q = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Quit_Smoking_Cigarettes,
    CASE SMQ050U
        WHEN 1 THEN "Days"
        WHEN 2 THEN "Weeks"
        WHEN 3 THEN "Months"
        WHEN 4 THEN "Years"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Quit_Smoking_Cigarettes_UOM,
    CASE
        WHEN SMD057 BETWEEN 2 AND 90 THEN TRY_CAST(SMD057 AS STRING)
        WHEN SMD057 = 1 THEN "1 cigarette or less"
        WHEN SMD057 = 95 THEN "95 cigarettes or more"
        WHEN SMD057 = 777 THEN "Refused"
        WHEN SMD057 = 999 THEN "Don't know"
        ELSE "Missing"
    END AS No_Cigarettes_Smoked_Per_Day_When_Quit,
    CASE SMQ078
        WHEN 1 THEN "Within 5 minutes"
        WHEN 2 THEN "From 6 to 30 minutes"
        WHEN 3 THEN "From more than 30 minutes to one hour"
        WHEN 4 THEN "From more than 1 hour to 2 hours"
        WHEN 5 THEN "From more than 2 hours to 3 hours"
        WHEN 6 THEN "From more than 3 hours to 4 hours"
        WHEN 7 THEN "More than 4 hours"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Soon_After_Waking_Do_You_Smoke,
    CASE
        WHEN SMD641 BETWEEN 0 AND 30 THEN TRY_CAST(SMD641 AS STRING)
        WHEN SMD641 = 77 THEN "Refused"
        WHEN SMD641 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS No_Days_Smoked_Cigs_During_Past_30_Days,
    CASE
        WHEN SMD650 BETWEEN 2 AND 60 THEN TRY_CAST(SMD650 AS STRING)
        WHEN SMD650 = 1 THEN "1 cigarette or less"
        WHEN SMD650 = 95 THEN "95 cigarettes or more"
        WHEN SMD650 = 777 THEN "Refused"
        WHEN SMD650 = 999 THEN "Don't know"
        ELSE "Missing"
    END AS Avg_No_Cigarettes_Per_Day_During_Past_30_Days,
    CASE SMD093
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 3 THEN "No usual brand"
        WHEN 4 THEN "Rolls own"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS May_I_Please_See_The_Pack_Of_Cigarettes,
    SMDUPCA AS Cig_12_Digit_Universal_Product_Code_UPC,
    SMD100BR AS Cigarette_Brand_Sub_Brand,
    CASE SMD100FL
        WHEN 0 THEN "Non-filter"
        WHEN 1 THEN "Filter"
        ELSE "Missing"
    END AS Cigarette_Filter_Type,
    CASE SMD100MN
        WHEN 0 THEN "Non-menthol"
        WHEN 1 THEN "Filter"
        ELSE "Missing"
    END AS Cigarette_Menthol_Indicator,
    CASE SMD100LN
        WHEN 1 THEN "Regular (68-72 mm)"
        WHEN 2 THEN "King (79-88 mm)"
        WHEN 3 THEN "Long (94-101 mm)"
        WHEN 4 THEN "Ultra long (110-121 mm)"
        ELSE "Missing"
    END AS Cigarette_Length,
    SMD100TR AS FTC_Tar_Content,
    SMD100CO AS FTC_Carbon_Monoxide_Content,
    CASE SMQ621
        WHEN 1 THEN "I have never smoked, not even a puff"
        WHEN 2 THEN "1 or more puffs but never a whole cigarette"
        WHEN 3 THEN "1 cigarette"
        WHEN 4 THEN "2 to 5 cigarettes"
        WHEN 5 THEN "6 to 15 cigarettes"
        WHEN 6 THEN "16 to 25 cigarettes"
        WHEN 7 THEN "26 to 99 cigarettes"
        WHEN 8 THEN "100 or more cigarettes"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Cigarettes_Smoked_In_Entire_Life,
    CASE
        WHEN SMD630 BETWEEN 8 AND 17 THEN TRY_CAST(SMD630 AS STRING)
        WHEN SMD630 = 6 THEN "6 years or less"
        WHEN SMD630 = 77 THEN "Refused"
        WHEN SMD630 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS Age_First_Smoked_Whole_Cigarette,
    CASE SMQ661
        WHEN 1 THEN "Marlboro"
        WHEN 2 THEN "Camel"
        WHEN 3 THEN "Newport"
        WHEN 8 THEN "Other brand"
        WHEN 9 THEN "No usual brand"
        WHEN 10 THEN "Hand-rolled cigarettes"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Brand_Of_Cigarettes_Smoked_Past_30_Days,
    CASE SMQ665A
        WHEN 1 THEN "MARLBORO RED"
        WHEN 2 THEN "MARLBORO RED 83S"
        WHEN 3 THEN "MARLBORO GOLD"
        WHEN 4 THEN "MARLBORO GOLD MENTHOL"
        WHEN 5 THEN "MARLBORO SILVER"
        WHEN 6 THEN "MARLBORO BLACK"
        WHEN 7 THEN "MARLBORO MENTHOL"
        WHEN 8 THEN "OTHER MARLBORO"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Marlboro_Variety,
    CASE SMQ665B
        WHEN 1 THEN "CAMEL"
        WHEN 2 THEN "CAMEL BLUE"
        WHEN 3 THEN "CAMEL CRUSH"
        WHEN 4 THEN "CAMEL CRUSH BOLD"
        WHEN 5 THEN "CAMEL MENTHOL"
        WHEN 6 THEN "CAMEL MENTHOL SILVER"
        WHEN 7 THEN "OTHER CAMEL"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Camel_Variety,
    CASE SMQ665C
        WHEN 1 THEN "NEWPORT"
        WHEN 2 THEN "NEWPORT MENTHOL GOLD"
        WHEN 3 THEN "OTHER NEWPORT"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Newport_Variety,
    CASE SMQ665D
        WHEN 1 THEN "BASIC"
        WHEN 2 THEN "DORAL RED 100S"
        WHEN 3 THEN "DORAL MENTHOL GOLD BOX 100S"
        WHEN 4 THEN "GPC"
        WHEN 5 THEN "GPC MENTHOL"
        WHEN 6 THEN "KOOL BLUE MENTHOL 100S"
        WHEN 7 THEN "KOOL TRUE MENTHOL"
        WHEN 8 THEN "VIRGINIA SLIMS"
        WHEN 9 THEN "OTHER BRAND"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Other_Brand,
    CASE SMQ670
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Tried_To_Quit_Smoking,
    CASE
        WHEN SMQ848 BETWEEN 1 AND 20 THEN TRY_CAST(SMQ848 AS STRING)
        WHEN SMQ848 = 777 THEN "Refused"
        WHEN SMQ848 = 999 THEN "Don't know"
        ELSE "Missing"
    END AS No_Times_Stopped_Smoking_Cigarettes,
    CASE
        WHEN SMQ852Q BETWEEN 1 AND 364 THEN TRY_CAST(SMQ852Q AS STRING)
        WHEN SMQ852Q = 0 THEN "Less than one day"
        WHEN SMQ852Q = 7777 THEN "Refused"
        WHEN SMQ852Q = 9999 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Were_You_Able_To_Stop_Smoking,
    CASE SMQ852U
        WHEN 1 THEN "Days"
        WHEN 2 THEN "Weeks"
        WHEN 3 THEN "Months"
        WHEN 4 THEN "Years"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Were_You_Able_To_Stop_Smoking_UOM,
    CASE SMQ890
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Ever_Smoked_A_Cigar_Even_1_Time,
    CASE
        WHEN SMQ895 BETWEEN 0 AND 30 THEN TRY_CAST(SMQ895 AS STRING)
        WHEN SMQ895 = 77 THEN "Refused"
        WHEN SMQ895 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Many_Days_Smoked_A_Cigar,
    CASE SMQ900
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Ever_Used_An_e_Cigarette,
    CASE
        WHEN SMQ905 BETWEEN 0 AND 30 THEN TRY_CAST(SMQ905 AS STRING)
        WHEN SMQ905 = 77 THEN "Refused"
        WHEN SMQ905 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Many_Days_Used_An_e_Cigarette,
    CASE SMQ910
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Ever_Used_Smokeless_Tobacco,
    CASE
        WHEN SMQ915 BETWEEN 0 AND 30 THEN TRY_CAST(SMQ915 AS STRING)
        WHEN SMQ915 = 77 THEN "Refused"
        WHEN SMQ915 = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Many_Days_Used_Smokeless_Tobacco,
    CASE SMAQUEX2
        WHEN 1 THEN "Home Interview (18+ Yrs)"
        WHEN 2 THEN "ACASI (12 - 17 Yrs)"
        ELSE "Missing"
    END AS Questionnaire_Mode_Flag
FROM nhanes_2017___2018.nhanes_bronze.smq_j
;