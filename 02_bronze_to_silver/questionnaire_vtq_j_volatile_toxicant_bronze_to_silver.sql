CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.volatile_toxicant AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    WTSVOC2Y AS VOC_Subsample_Weight,
    CASE VTQ210
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Attached_Garage,
    CASE VTQ200A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Store_Paints_Or_Fuels_Inside_Home,
    CASE VTQ231A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Use_Moth_Balls_Or_Toilet_Deodorizers,
    CASE VTQ233A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Past_3_Days_Inhale_Smoke_For_10_Minutes,
    CASE VTQ233B
        WHEN 1 THEN "Today"
        WHEN 2 THEN "Yesterday"
        WHEN 3 THEN "More than 2 days"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS When_Did_You_Last_Inhale_Smoke_For_10min,
    CASE VTQ241A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Did_You_Cook_With_Natural_Gas,
    CASE
        WHEN VTD241B BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD241B = 0 THEN "Less than one hour"
        WHEN VTD241B = 77 THEN "Refused"
        WHEN VTD241B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS Long_Ago_Did_You_Cook_With_Natural_Gas,
    CASE VTQ244A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Did_You_Pump_Gas_Into_Your_Car,
    CASE
        WHEN VTD244B BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD244B = 0 THEN "Less than one hour"
        WHEN VTD244B = 77 THEN "Refused"
        WHEN VTD244B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS Long_Ago_Did_You_Pump_Gas_In_Your_Car,
    CASE VTQ251A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Spend_Time_In_Pool_Hot_Tub_Steam_Room,
    CASE
        WHEN VTD251B BETWEEN 2 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD251B = 0 THEN "Less than one hour"
        WHEN VTD251B = 77 THEN "Refused"
        WHEN VTD251B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Ago_Since_At_Pool_Hot_Tub,
    CASE VTQ261A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS In_Last_48_Hrs_Use_Dry_Cleaning_Solvent,
    CASE
        WHEN VTD261B BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD261B = 0 THEN "Less than one hour"
        WHEN VTD261B = 77 THEN "Refused"
        WHEN VTD261B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS Long_Since_Use_Dry_Cleaning_Solvents,
    CASE VTQ271A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS In_Last_48_Hrs_Bathe_For_5_Plus_Minutes,
    CASE
        WHEN VTD271B BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD271B = 0 THEN "Less than one hour"
        WHEN VTD271B = 77 THEN "Refused"
        WHEN VTD271B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_In_Hrs_Since_You_Bathed,
    CASE VTQ281A
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS In_Past_48_Hrs_Breathe_Paint_Fumes,
    CASE
        WHEN VTD281B BETWEEN 1 AND 46 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD281B = 0 THEN "Less than one hour"
        WHEN VTD281B = 77 THEN "Refused"
        WHEN VTD281B = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Breathed_Paint_Fumes,
    CASE VTQ281C
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS In_Past_48_Hrs_Breathe_Diesel_Fumes,
    CASE
        WHEN VTD281D BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD281D = 0 THEN "Less than one hour"
        WHEN VTD281D = 77 THEN "Refused"
        WHEN VTD281D = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Breathed_Diesel_Fumes,
    CASE VTQ281E
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Breathe_Fingernail_Polish_Fumes,
    CASE
        WHEN VTD281F BETWEEN 1 AND 48 THEN CONCAT(TRY_CAST(VTD241B AS STRING), " hour")
        WHEN VTD281F = 0 THEN "Less than one hour"
        WHEN VTD281F = 77 THEN "Refused"
        WHEN VTD281F = 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Long_Since_Breathed_Polish_Fumes
FROM nhanes_2017___2018.nhanes_bronze.vtq_j
;