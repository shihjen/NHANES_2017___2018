CREATE OR REPLACE TABLE nhanes_2017___2018.examination_silver.liver_ultrasound_transient_elastography AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE LUAXSTAT
        WHEN 1 THEN "Complete"
        WHEN 2 THEN "Partial"
        WHEN 3 THEN "Ineligible"
        WHEN 4 THEN "Not done"
        ELSE "Missing"
    END AS Elastography_Exam_Status,
    CASE LUARXNC
        WHEN 1 THEN "Fasting < 3hrs"
        WHEN 2 THEN "Unable to obtain 10 valid measures"
        WHEN 3 THEN "IQR/M >30%"
        ELSE "Missing"
    END AS Reason_For_Partial_Exam,
    CASE LUARXND
        WHEN 1 THEN "Participant refusal"
        WHEN 2 THEN "Limited time"
        WHEN 3 THEN "Other (e.g. physical or technical limitations )"
        ELSE "Missing"
    END AS Reason_Exam_Not_Done,
    CASE LUARXIN
        WHEN 1 THEN "Pregnant/ Unable to get urine to test for pregnancy"
        WHEN 2 THEN "Other (e.g. insulin pump or other implantable electronic device)"
        ELSE "Missing"
    END AS Reason_Ineligible,
    LUAPNME AS Exam_Wand_Type,
    LUANMVGP AS Count_Complete_Measures_From_Final_Wand,
    LUANMTGP AS Count_Measures_Attempted_Wit_Final_Wand,
    LUATECH AS Health_Technician_Code,
    LUXSMED AS Median_Stiffness_E_kilopascals_kPa,
    LUXSIQR AS Stiffness_E_Interquartile_Range_IQRe,
    LUXSIQRM AS Ratio_Stiffness_IQRe_Median_E,
    LUXCAPM AS Median_CAP_Decibels_Per_Meter_dB_m,
    LUXCPIQR AS CAP_Interquartile_Range_IQRc
FROM nhanes_2017___2018.nhanes_bronze.lux_j
;