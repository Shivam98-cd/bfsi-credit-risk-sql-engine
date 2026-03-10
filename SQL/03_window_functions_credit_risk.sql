use bfsi_project;
-- Rank Customers by Credit Score (Risk Ranking) (Identify top safe customers.)

SELECT Customer_ID, Customer_Name, Credit_History_Score,
       dense_rank() OVER (ORDER BY Credit_History_Score DESC) AS Credit_Rank
FROM credit_risk_customers;

-- Running Total of Loan Amount Disbursed
SELECT Application_Date,
       SUM(Loan_Amount) OVER (ORDER BY Application_Date) AS Running_Total_Loan_Amount
FROM credit_risk_customers
ORDER BY Application_Date;

-- Running Average of Credit Score (Portfolio Health)
SELECT Application_Date, Credit_History_Score,
       AVG(Credit_History_Score) 
       OVER (ORDER BY Application_Date) AS Running_Avg_CreditScore
FROM credit_risk_customers;

-- 3-Month Moving Average Default Rate
SELECT 
    DATE_FORMAT(Application_Date,'%Y-%m') AS Month,
    AVG(Loan_Default) OVER (
        ORDER BY DATE_FORMAT(Application_Date,'%Y-%m')
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Avg_Default_Rate
FROM credit_risk_customers;

-- Rolling 7-Day Default Count
SELECT Application_Date,
       SUM(Loan_Default) OVER (
           ORDER BY Application_Date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
       ) AS Rolling_7Day_Defaults
FROM credit_risk_customers;

-- Cumulative Default Percentage
SELECT Application_Date,
       SUM(Loan_Default) OVER (ORDER BY Application_Date) * 100.0 /
       COUNT(*) OVER () AS Cumulative_Default_Percentage
FROM credit_risk_customers;

-- Running Risk Exposure by City
SELECT City, Application_Date,
       SUM(Loan_Amount) OVER (
           PARTITION BY City 
           ORDER BY Application_Date
       ) AS Running_City_Exposure
FROM credit_risk_customers;
