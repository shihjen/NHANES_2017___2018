CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.dual_energy_x_ray_absorptiometry_spine AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE DXASPNST
        WHEN 1 THEN "Spine scan completed, all vertebrae are valid"
        WHEN 2 THEN "Spine scan completed, but one or more vertebrae are invalid"
        WHEN 4 THEN "Spine not scanned, weight > 450 lbs"
        WHEN 5 THEN "Spine not scanned, other reason"
        ELSE "Missing"
    END AS Spine_Scan_Status,
    CASE DXXOSBCC
        WHEN 0 THEN "Valid"
        WHEN 1 THEN "Invalid"
        ELSE "Missing"
    END AS Total_Spine_BMD_Invalidity_Code,
    CASE DXXL1BCC
        WHEN 0 THEN "Valid data"
        WHEN 1 THEN "Removable or non-removable objects"
        WHEN 3 THEN "Excessive x-ray noise due to morbid obesity"
        WHEN 4 THEN "Insufficient scan area"
        WHEN 5 THEN "Movement"
        WHEN 6 THEN "Other (degenerative diseases, spinal fusion, fractures)"
        ELSE "Missing"
    END AS L1_BMD_Invalidity_Code,
    CASE DXXL2BCC
        WHEN 0 THEN "Valid data"
        WHEN 1 THEN "Removable or non-removable objects"
        WHEN 3 THEN "Excessive x-ray noise due to morbid obesity"
        WHEN 4 THEN "Insufficient scan area"
        WHEN 5 THEN "Movement"
        WHEN 6 THEN "Other (degenerative diseases, spinal fusion, fractures)"
        ELSE "Missing"
    END AS L2_BMD_Invalidity_Code,
    CASE DXXL3BCC
        WHEN 0 THEN "Valid data"
        WHEN 1 THEN "Removable or non-removable objects"
        WHEN 3 THEN "Excessive x-ray noise due to morbid obesity"
        WHEN 4 THEN "Insufficient scan area"
        WHEN 5 THEN "Movement"
        WHEN 6 THEN "Other (degenerative diseases, spinal fusion, fractures)"
        ELSE "Missing"
    END AS L3_BMD_Invalidity_Code,
    CASE DXXL4BCC
        WHEN 0 THEN "Valid data"
        WHEN 1 THEN "Removable or non-removable objects"
        WHEN 3 THEN "Excessive x-ray noise due to morbid obesity"
        WHEN 4 THEN "Insufficient scan area"
        WHEN 5 THEN "Movement"
        WHEN 6 THEN "Other (degenerative diseases, spinal fusion, fractures)"
        ELSE "Missing"
    END AS L4_BMD_Invalidity_Code,
    DXXOSBMD AS Total_Spine_BMD,
    DXXOSBMC AS Total_Spine_BMC,
    DXXOSA AS Total_Spine_Area,
    DXXL1BMD AS L1_BMD,
    DXXL1BMC AS L1_BMC,
    DXXL1A AS L1_Area,
    DXXL2BMD AS L2_BMD,
    DXXL2BMC AS L2_BMC,
    DXXL2A AS L2_Area,
    DXXL3BMD AS L3_BMD,
    DXXL3BMC AS L3_BMC,
    DXXL3A AS L3_Area,
    DXXL4BMD AS L4_BMD,
    DXXL4BMC AS L4_BMC,
    DXXL4A AS L4_Area,
    DXASPNK AS Calculated_K_For_Spine,
    DXASPND0 AS Calculated_DO_For_Spine
FROM nhanes_2017___2018.nhanes_bronze.dxxspn_j
;