CREATE OR REPLACE TABLE nhanes_2017___2018.questionnaire_silver.income AS
SELECT DISTINCT
    SEQN AS Respondent_ID,
    CASE INQ020
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Wages_Salaries,
    CASE INQ012
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Self_Employment,
    CASE INQ030
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Social_Security_Or_RR,
    CASE INQ060
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Other_Disability_Pension,
    CASE INQ080
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Retirement_Survivor_Pension,
    CASE INQ090
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Supplemental_Security_Income,
    CASE INQ132
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_State_County_Cash_Assistance,
    CASE INQ140
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Interest_Dividends_Or_Rental,
    CASE INQ150
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Income_From_Other_Sources,
    CASE IND235
        WHEN 1 THEN "$0 - $399"
        WHEN 2 THEN "$400 - $799"
        WHEN 3 THEN "$800 - $1,249"
        WHEN 4 THEN "$1,250 - $1,649"
        WHEN 5 THEN "$1,650 - $2,099"
        WHEN 6 THEN "$2,100 - $2,899"
        WHEN 7 THEN "$2,900 - $3,749"
        WHEN 8 THEN "$3,750 - $4,599"
        WHEN 9 THEN "$4,600 - $5,399"
        WHEN 10 THEN "$5,400 - $6,249"
        WHEN 11 THEN "$6,250 - $8,399"
        WHEN 12 THEN "$8,400 and over"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Monthly_Family_Income,
    INDFMMPI AS Family_Monthly_Poverty_Level_Index,
    CASE INDFMMPC
        WHEN 1 THEN "Monthly poverty level index <= 1.30"
        WHEN 2 THEN "1.30 < Monthly poverty level index <= 1.85"
        WHEN 3 THEN "Monthly poverty level index > 1.85"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Family_Monthly_Poverty_Level_Category,
    CASE INQ300
        WHEN 1 THEN "Yes"
        WHEN 2 THEN "No"
        WHEN 7 THEN "Refused"
        WHEN 9 THEN "Don't know"
        ELSE "Missing"
    END AS Family_Has_Savings_More_Than_20000,
    CASE IND310
        WHEN 1 THEN "$0 - $3,000"
        WHEN 2 THEN "$3,001 - $5,000"
        WHEN 3 THEN "$5,001 - $10,000"
        WHEN 4 THEN "$10,001 - $15,000"
        WHEN 5 THEN "$15,001 - $20,000"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS Total_Savings_Cash_Assets_For_The_Family,
    CASE INQ320
        WHEN 1 THEN "In my car"
        WHEN 2 THEN "In a car that belongs to someone I live with"
        WHEN 3 THEN "In a car that belongs to someone who lives elsewhere"
        WHEN 4 THEN "Walk"
        WHEN 5 THEN "Ride bicycle"
        WHEN 6 THEN "Bus, subway or other public transit"
        WHEN 7 THEN "Taxi or other paid driver"
        WHEN 8 THEN "Someone else delivers groceries"
        WHEN 9 THEN "Other"
        WHEN 66 THEN "No usual mode of traveling to store"
        WHEN 77 THEN "Refused"
        WHEN 99 THEN "Don't know"
        ELSE "Missing"
    END AS How_Do_You_Get_To_The_Grocery_Store
FROM nhanes_2017___2018.nhanes_bronze.inq_j
;