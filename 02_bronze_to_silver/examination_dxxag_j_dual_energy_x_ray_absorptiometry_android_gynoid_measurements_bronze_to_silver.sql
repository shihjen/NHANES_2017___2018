CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.dual_energy_x_ray_absorptiometry_android_gynoid_measurements AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE DXXAGST
        WHEN 1 THEN "Whole body scan completed; android/gynoid region is valid"
        WHEN 2 THEN "Whole body scan completed, but android or gynoid region is invalid"
        WHEN 3 THEN "Whole body not scanned, pregnancy"
        WHEN 4 THEN "Whole body not scanned, weight > 450 lbs"
        WHEN 5 THEN "Whole body not scanned, height > 6'5”"
        WHEN 6 THEN "Whole body not scanned, other reason"
        ELSE "Missing"
    END AS Android_Gynoid_Region_Status,
    CASE DXXVATV
        WHEN 0 THEN "Valid"
        WHEN 1 THEN "Invalid"
        ELSE "Missing"
    END AS VAT_And_SAT_Invalidity_Code,
    CASE DXXANTV
        WHEN 0 THEN "Valid"
        WHEN 1 THEN "Invalid"
        ELSE "Missing"
    END AS Android_Region_Invalidity_Code,
    CASE DXXGYTV
        WHEN 0 THEN "Valid"
        WHEN 1 THEN "Invalid"
        ELSE "Missing"
    END AS Gynoid_Region_Invalidity_Code,
    DXXANFM AS Android_Fat_Mass,
    DXXANLM AS Android_Lean_Mass,
    DXXANTOM AS Android_Total_Mass,
    DXXGYFM AS Gynoid_Fat_Mass,
    DXXGYLM AS Gynoid_Lean_Mass,
    DXXGYTOM AS Gynoid_Total_Mass,
    DXXAGRAT AS Android_To_Gynoid_Ratio,
    DXXAPFAT AS Android_Percent_Fat,
    DXXGPFAT AS Gynoid_Percent_Fat,
    DXXSATA AS Subcutaneous_Fat_Area,
    DXXSATM AS Subcutaneous_Fat_Mass,
    DXXSATV AS Subcutaneous_Fat_Volume,
    DXXTATA AS Total_Abdominal_Fat_Area,
    DXXTATM AS Total_Abdominal_Fat_Mass,
    DXXTATV AS Total_Abdominal_Fat_Volume,
    DXXVFATA AS Visceral_Adipose_Tissue_Area,
    DXXVFATM AS Visceral_Adipose_Tissue_Mass,
    DXXVFATV AS Visceral_Adipose_Tissue_Volume
FROM nhanes_2017___2018.nhanes_bronze.dxxag_j
;