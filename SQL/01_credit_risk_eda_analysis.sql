use bfsi_project;
use bfsi_project;
-- Total Customers & Defaults
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(Loan_Default) AS Total_Defaults,
    ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Rate
FROM credit_risk_customers;

-- Default Rate by Employment
SELECT Employment_Status,
       COUNT(*) AS Customers,
       SUM(Loan_Default) AS Defaults,
       ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Percentage
FROM credit_risk_customers
GROUP BY Employment_Status
ORDER BY Default_Percentage DESC;

-- Demographic Analysis
SELECT 
    CASE 
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 45 THEN 'Mid Age'
        ELSE 'Senior'
    END AS Age_Group,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Age_Group;

-- Income Distribution Analysis
SELECT 
    MIN(Annual_Income) AS Min_Income,
    MAX(Annual_Income) AS Max_Income,
    AVG(Annual_Income) AS Avg_Income
FROM credit_risk_customers;

-- Loan Purpose Risk Analysis
SELECT Loan_Purpose,
       COUNT(*) AS Loans,
       SUM(Loan_Default) AS Defaults,
       ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Rate
FROM credit_risk_customers
GROUP BY Loan_Purpose
ORDER BY Default_Rate DESC;

-- Debt-to-Income Ratio Impact
SELECT 
    CASE 
        WHEN Debt_to_Income_Ratio < 0.3 THEN 'Low DTI'
        WHEN Debt_to_Income_Ratio BETWEEN 0.3 AND 0.45 THEN 'Moderate DTI'
        ELSE 'High DTI'
    END AS DTI_Category,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY DTI_Category;

-- Geographic Risk Concentration
SELECT City,
       AVG(Credit_History_Score) AS Avg_Credit_Score,
       SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY City;

-- Credit Score Segmentation
SELECT 
    CASE 
        WHEN Credit_History_Score < 600 THEN 'Poor'
        WHEN Credit_History_Score BETWEEN 600 AND 750 THEN 'Average'
        ELSE 'Excellent'
    END AS Credit_Category,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Credit_Category;

-- Repeat Borrower Analysis
SELECT Number_of_Past_Loans,
       COUNT(*) AS Customers,
       SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Number_of_Past_Loans
ORDER BY Number_of_Past_Loans;

-- Income vs Loan Amount
SELECT 
    ROUND(Annual_Income/100000)*100000 AS Income_Bucket,
    AVG(Loan_Amount) AS Avg_Loan
FROM credit_risk_customers
GROUP BY Income_Bucket
ORDER BY Income_Bucket;

-- Cohort / Time-Based EDA
SELECT YEAR(Application_Date) AS Year,
       COUNT(*) AS Total_Loans,
       AVG(Annual_Income) AS Avg_Income
FROM credit_risk_customers
GROUP BY Year;
