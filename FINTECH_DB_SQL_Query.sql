SELECT * FROM FINTECH_DB

-- Total_Loan_Application
SELECT COUNT(id) AS Total_Loan_Application FROM FINTECH_DB

-- MTD Total_Loan_Application
SELECT COUNT(id) AS MTD_TOTAL_Loan_Application FROM FINTECH_DB
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- Total_Loan_Amount_Disbursed 
SELECT SUM(loan_amount) AS Total_Loan_Amount_Disbursed FROM FINTECH_DB

-- MTD_Loan_Amount_Disbursed 
SELECT SUM(loan_amount) AS MTD_Loan_Amount_Disbursed  FROM FINTECH_DB
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- Total_Loan_Amount_Received
SELECT SUM(total_payment) AS Total_Loan_Amount_Received FROM FINTECH_DB

-- MTD_Loan_Amount_Received
SELECT SUM(total_payment) AS MTD_Loan_Amount_Received  FROM FINTECH_DB
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- Average_Intrest_Rate
SELECT ROUND(AVG(int_rate),4) * 100 AS Average_Intrest_Rate FROM FINTECH_DB

-- MTD_Average_Intrest_Rate
SELECT ROUND(AVG(int_rate),4) * 100 AS Average_Intrest_Rate FROM FINTECH_DB
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- AVERAGE_DEPT_TO_INCOME
SELECT ROUND(AVG(dti),4) * 100 AS AVERAGE_DEPT_TO_INCOME FROM FINTECH_DB

-- MTD_AVERAGE_DEPT_TO_INCOME
SELECT ROUND(AVG(dti),4) * 100 AS AVERAGE_DEPT_TO_INCOME FROM FINTECH_DB
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- PERCENTAGE_STATUS_OF_LOAN_STATUS
SELECT loan_status FROM FINTECH_DB

-- LOAN_STATUS_TABLE 
SELECT 
      loan_status,
      COUNT(id) AS Total_Number_Of_Loan_Applications,
      SUM(total_payment) AS Total_Amount_Received_To_Bank,
      SUM(loan_amount) AS Total_Funded_Amount_To_Applicants,
      AVG(int_rate * 100) AS Interest_Rate,
      Avg(dti * 100) AS DTI
    FROM FINTECH_DB
    GROUP BY loan_status

-- PROPORTION_GOOD_LOAN_APPLICATION ISSUED
SELECT 
    (COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN id END) * 100.0) / COUNT(id) AS FULLY_PAID_LOAN_PERCENT
FROM FINTECH_DB;

-- Number of Fully Paid + Current Loan Applicants
SELECT 
    COUNT(id) AS NUMBER_OF_FULLY_PAID_AND_CURRENT_LOAN_APPLICANTS
FROM FINTECH_DB
WHERE loan_status IN ('Fully Paid', 'Current');

-- Total Funded Amount for Fully Paid + Current Applicants
SELECT 
    SUM(loan_amount) AS FUNDED_AMOUNT_TO_FULLY_PAID_AND_CURRENT_APPLICANTS
FROM FINTECH_DB
WHERE loan_status IN ('Fully Paid', 'Current');

-- Total Returned Amount for Fully Paid + Current Applicants
SELECT 
    SUM(total_payment) AS RETURNED_AMOUNT_TO_FULLY_PAID_AND_CURRENT_APPLICANTS
FROM FINTECH_DB
WHERE loan_status IN ('Fully Paid', 'Current');

-- Percentage of Charged Off loans
SELECT 
    ROUND((COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / COUNT(id),4) AS CHARGED_OFF_LOAN_PERCENTAGE
FROM FINTECH_DB;

-- Number of Charged Off loan applicants
SELECT 
    COUNT(id) AS NUMBER_OF_CHARGED_OFF_LOAN_APPLICANTS 
FROM FINTECH_DB
WHERE loan_status = 'Charged Off';

-- Total funded amount to Charged Off applicants
SELECT 
    SUM(loan_amount) AS FUNDED_AMOUNT_TO_CHARGED_OFF_APPLICANTS 
FROM FINTECH_DB
WHERE loan_status = 'Charged Off';

-- Total returned amount from Charged Off applicants
SELECT 
    SUM(total_payment) AS RETURNED_AMOUNT_FROM_CHARGED_OFF_APPLICANTS 
FROM FINTECH_DB
WHERE loan_status = 'Charged Off';
-------------------------------------------------------------------
-- ### Visuals ###
------------------------------------------------------------------
-- Area Chart + Dynamic Measure Calculation
-- Number of Applicant By Months...

SELECT 
MONTH(issue_date) AS Month_Number,
DATENAME( MONTH, issue_date) AS Month_Name,
COUNT(id) AS Total_Number_Of_Loan_Application,
SUM(loan_amount) AS Total_Amount_Received_To_Bank,
SUM(total_payment) AS Total_Funded_Amount_To_Bank
FROM FINTECH_DB
GROUP BY MONTH(issue_date),DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date) 

-- Shape Map( Regional Map )
-- Total Loan Application By States...

SELECT address_state,
COUNT(id) AS Total_Number_Of_Loan_Application,
SUM(loan_amount) AS Total_Amount_Received_To_Bank,
SUM(total_payment) AS Total_Funded_Amount_To_Bank
FROM FINTECH_DB
GROUP BY address_state
ORDER BY COUNT(id) DESC

-- Loan Term Analysis ( Donut/ PIE chart )
-- Total Loan Applicants By Term

SELECT term,
COUNT(id) AS  Total_Number_Of_Loan_Application,
SUM(loan_amount) AS Total_Amount_Received_To_Bank,
SUM(total_payment) AS Total_Funded_Amount_To_Bank
FROM FINTECH_DB
GROUP BY term
ORDER BY term

-- Stacked Bar Chart
-- Total Loan Applications By Employee Length

SELECT emp_length,
COUNT(id) AS  Total_Number_Of_Loan_Application
FROM FINTECH_DB
GROUP BY emp_length

-- Stacked Bar Chart
-- Total Loan Application By Purpose

SELECT purpose,
COUNT(id) AS  Total_Number_Of_Loan_Application
FROM FINTECH_DB
WHERE grade = 'A' OR address_state = 'CA'
GROUP BY purpose
ORDER BY COUNT(id) DESC

/*
-- With Respect to Owner_ship
SELECT home_ownership,
COUNT(id) AS  Total_Number_Of_Loan_Application
FROM FINTECH_DB
GROUP BY home_ownership
*/

-- Gauge 
-- Loan Quality Performance 

SELECT 
    COUNT(*) AS [Total Number of Loan Applicants],
    SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END) AS [Good Loan Applicants],
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS [Bad Loan Applicants],
    CAST(
        100.0 * SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END) / 
        COUNT(*) AS DECIMAL(10,2)
    ) AS [Good Loan %]
FROM FINTECH_DB;

