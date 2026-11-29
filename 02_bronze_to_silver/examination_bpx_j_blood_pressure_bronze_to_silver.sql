CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.blood_pressure AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE PEASCCT1
        WHEN 1 THEN "Safety exclusion"
        WHEN 2 THEN "SP refusal"
        WHEN 3 THEN "Time constraints"
        WHEN 4 THEN "Other"
        ELSE "Missing"
    END AS Blood_Pressure_Comment,
    BPXCHR AS 60sec_HR_30sec_HR_x_2,
    CASE BPAARM
        WHEN 1 THEN "Right"
        WHEN 2 THEN "Left"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Arm_Selected,
    CASE BPACSZ
        WHEN 1 THEN "Infant (6X12)"
        WHEN 2 THEN "Child (9X17)"
        WHEN 3 THEN "Adult (12X22)"
        WHEN 4 THEN "Large (15X32)"
        WHEN 5 THEN "Thigh (18X35)"
        ELSE "Missing"
    END AS Coded_Cuff_Size,
    BPXPLS AS 60sec_Pulse_30sec_Pulse_x_2,
    CASE BPXPULS
        WHEN 1 THEN "Regular"
        WHEN 2 THEN "Irregular"
        ELSE "Missing"
    END AS Pulse_Regular_Or_Irregular,
    CASE BPXPTY 
        WHEN 1 THEN "Radial"
        WHEN 2 THEN "Brachial"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Pulse_Type,
    BPXML1 AS MIL_Maximum_Inflation_Levels_mmHg,
    BPXSY1 AS Systolic_Blood_Pres_1st_Reading_mmHg,
    BPXDI1 AS Diastolic_Blood_Pres_1st_Reading_mmHg,
    CASE BPAEN1
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Enhancement_Used_First_Reading,
    BPXSY2 AS Systolic_Blood_Pres_2nd_Reading_mmHg,
    BPXDI2 AS Diastolic_Blood_Pres_2nd_Reading_mmHg,
    CASE BPAEN2
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Enhancement_Used_Second_Reading,
    BPXSY3 AS Systolic_Blood_Pres_3rd_Reading_mmHg,
    BPXDI3 AS Diastolic_Blood_Pres_3rd_Reading_mmHg,
    CASE BPAEN3
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Enhancement_Used_Third_Reading,
    BPXSY4 AS Systolic_Blood_Pres_4th_Reading_mmHg,
    BPXDI4 AS Diastolic_Blood_Pres_4th_Reading_mmHg,
    CASE BPAEN4
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 8 THEN "Could not obtain"
        ELSE "Missing"
    END AS Enhancement_Used_Fourth_Reading
FROM nhanes_2017___2018.nhanes_bronze.bpx_j
;