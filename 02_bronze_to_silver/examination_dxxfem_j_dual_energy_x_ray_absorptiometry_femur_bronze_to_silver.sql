CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.dual_energy_x_ray_absorptiometry_femur AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE DXAFMRST
        WHEN 1 THEN "Femur scan completed, all data are valid"
        WHEN 2 THEN "Femur scan completed, but all data are invalid"
        WHEN 4 THEN "Femur not scanned, weight > 450 lbs"
        WHEN 5 THEN "Femur not scanned, other reason"
        ELSE "Missing"
    END AS Femur_Scan_Status,
    CASE DXXFMBCC
        WHEN 0 THEN "Valid data"
        WHEN 1 THEN "Removable or non-removable objects"
        WHEN 3 THEN "Excessive x-ray noise due to obesity"
        WHEN 4 THEN "Body parts out of scan region"
        WHEN 5 THEN "Positioning problem"
        WHEN 6 THEN "Other (includes panniculus, participant motion, unknown artifact)"
        ELSE "Missing"
    END AS Total_Femur_BMD_Invalidity_Code,
    DXXOFBMD AS Total_Femur_BMD,
    DXXOFBMC AS Total_Femur_BMC,
    DXXOFA AS Total_Femur_Area,
    DXXNKBMD AS Femoral_Neck_BMD,
    DXXNKBMC AS Femoral_Neck_BMC,
    DXXNKA AS Femoral_Neck_Area,
    DXXTRBMD AS Trochanter_BMD,
    DXXTRBMC AS Trochanter_BMC,
    DXXTRA AS Trochanter_Area,
    DXXINBMD AS Intertrochanter_BMD,
    DXXINBMC AS Intertrochanter_BMC,
    DXXINA AS Intertrochanter_Area,
    DXXWDBMD AS Wards_Triangle_BMD,
    DXXWDBMC AS Wards_Triangle_BMC,
    DXXWDA AS Wards_Triangle_Area,
    DXAFMRK AS Calculated_K_For_Femur,
    DXAFMRD0 AS Calculated_DO_For_Femur
FROM nhanes_2017___2018.nhanes_bronze.dxxfem_j
;