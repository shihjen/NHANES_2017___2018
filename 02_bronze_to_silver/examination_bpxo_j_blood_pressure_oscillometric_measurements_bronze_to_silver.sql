CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.blood_pressure_oscillometric_measurements AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE BPAOARM
        WHEN "L" THEN "Left"
        WHEN "R" THEN "Right"
    END AS Arm_Selected_Oscillometric,
    CASE BPAOCSZ
        WHEN 2 THEN "17-21.9 (bladder size = 9.20 x 16.68 cm)"
        WHEN 3 THEN "22-31.9 (bladder size = 12.49 x 23.52 cm)"
        WHEN 4 THEN "32-41.9 (bladder size = 14.98 x 31.19 cm)"
        WHEN 5 THEN "42-50 (bladder size = 17.98 x 37.89 cm)"
        ELSE "Missing"
    END AS Coded_Cuff_Size_Oscillometric,
    BPAOMNTS AS Minutes_Between_Mercury_and_Oscillometric,
    BPXOSY1 AS Systolic_1st_Oscillometric_Reading,
    BPXODI1 AS Diastolic_1st_Oscillometric_Reading,
    BPXOSY2 AS Systolic_2nd_Oscillometric_Reading,
    BPXODI2 AS Diastolic_2nd_Oscillometric_Reading,
    BPXOSY3 AS Systolic_3rd_Oscillometric_Reading,
    BPXODI3 AS Diastolic_3rd_Oscillometric_Reading,
    BPXOPLS1 AS Pulse_1st_Oscillometric_Reading,
    BPXOPLS2 AS Pulse_2nd_Oscillometric_Reading,
    BPXOPLS3 AS Pulse_3rd_Oscillometric_Reading
FROM nhanes_2017___2018.nhanes_bronze.bpxo_j
;