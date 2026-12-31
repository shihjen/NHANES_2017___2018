CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.occupation AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE OCD150
        WHEN 1 THEN "Working at a job or business"
        WHEN 2 THEN "With a job or business but not at work"
        WHEN 3 THEN "Looking for work"
        WHEN 4 THEN "Not working at a job or business"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Type_Of_Work_Done_Last_Week,
    CASE
        WHEN OCQ180 BETWEEN 6 AND 78 THEN TRY_CAST(OCQ180 AS STRING)
        WHEN OCQ180 = 5 THEN "1-5 Hours"
        WHEN OCQ180 = 80 THEN "80 Hours or more"
        WHEN OCQ180 = 77777 THEN "Refused"
        WHEN OCQ180 = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS Hours_Worked_Last_Week_At_All_Jobs,
    CASE OCQ210
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Usually_Work_35_Or_More_Hours_Per_Week,
    CASE OCQ260
        WHEN 1 THEN "An employee of a private company, business, or individual for wages, salary, or commission"
        WHEN 2 THEN "A federal government employee"
        WHEN 3 THEN "A state government employee"
        WHEN 4 THEN "A local government employee"
        WHEN 5 THEN "Self-employed in own business, professional practice or farm"
        WHEN 6 THEN "Working without pay in family business or farm"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Description_Of_Job_Work_Situation,
    CASE
        WHEN OCD270 BETWEEN 1 AND 468 THEN TRY_CAST(OCD270 AS STRING)
        WHEN OCD270 = 0 THEN "Less than 1 month"
        WHEN OCD270 = 480 THEN "480 Months or more"
        WHEN OCD270 = 77777 THEN "Refused"
        WHEN OCD270 = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS Number_Of_Months_Working_In_The_Main_Job,
    CASE OCQ670
        WHEN 1 THEN "Traditional 9 AM to 5 PM day"
        WHEN 2 THEN "Evening or nights"
        WHEN 3 THEN "Early mornings"
        WHEN 5 THEN "Variable (early mornings, days, and nights)"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Overall_Work_Schedule_Past_3_Months,
    CASE OCQ380
        WHEN 1 THEN "Taking care of house or family"
        WHEN 2 THEN "Going to school"
        WHEN 3 THEN "Retired"
        WHEN 4 THEN "Unable to work for health reasons"
        WHEN 5 THEN "On layoff"
        WHEN 6 THEN "Disabled"
        WHEN 7 THEN "Other"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Main_Reason_Did_Not_Work_Last_Week,
    CASE OCD390G
        WHEN 1 THEN "Enter occupation"
        WHEN 2 THEN "Same as current occupation"
        WHEN 3 THEN "Armed forces"
        WHEN 4 THEN "Never worked"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Kind_Of_Work_You_Have_Done_The_Longest,
    CASE
        WHEN OCD395 BETWEEN 6 AND 588 THEN TRY_CAST(OCD395 AS STRING)
        WHEN OCD395 = 5 THEN "0-5 Months"
        WHEN OCD395 = 600 THEN "600 Months or more"
        WHEN OCD395 = 77777 THEN "Refused"
        WHEN OCD395 = 99999 THEN "Don't know"
        ELSE "Missing"
    END AS Duration_Of_Longest_Job_Months
FROM nhanes_2017___2018.nhanes_bronze.ocq_j
;