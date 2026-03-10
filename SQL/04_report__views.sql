use bfsi_project;
-- Customer Risk Segmentation View(Purpose: Classify customers into Low / Medium / High Risk)
CREATE VIEW vw_customer_risk_segmentation AS
SELECT 
    Customer_ID,
    Customer_Name,
    Credit_History_Score,
    Debt_to_Income_Ratio,
    CASE
        WHEN Credit_History_Score >= 750 AND Debt_to_Income_Ratio < 0.3 THEN 'Low Risk'
        WHEN Credit_History_Score BETWEEN 650 AND 749 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS Risk_Category
FROM credit_risk_customers;

-- Default Risk Monitoring View (Purpose: Identify high default probability customers)
CREATE VIEW vw_default_risk_monitoring AS
SELECT 
    Customer_ID,
    Customer_Name,
    Annual_Income,
    Credit_History_Score,
    Debt_to_Income_Ratio,
    Loan_Amount,
    Loan_Default
FROM credit_risk_customers
WHERE Credit_History_Score < 600 
   OR Debt_to_Income_Ratio > 0.4;
   
-- City-wise Loan & Default Analysis(Purpose: Regional expansion & risk control)
CREATE VIEW vw_city_loan_default_analysis AS
SELECT 
    City,
    COUNT(*) AS Total_Customers,
    SUM(Loan_Amount) AS Total_Loan_Amount,
    SUM(Loan_Default) AS Total_Defaults,
    ROUND(SUM(Loan_Default) * 100.0 / COUNT(*), 2) AS Default_Rate
FROM  credit_risk_customers
GROUP BY City;

-- Loan Portfolio Summary View (Purpose: Overall portfolio performance snapshot)
CREATE VIEW vw_loan_portfolio_summary AS
SELECT 
    COUNT(*) AS Total_Loans,
    ROUND(SUM(Loan_Amount),2) AS Total_Exposure,
    ROUND(AVG(Loan_Amount),2) AS Avg_Loan_Amount,
    ROUND(AVG(Interest_Rate),2) AS Avg_Interest_Rate,
    SUM(Loan_Default) AS Total_Defaults
FROM credit_risk_customers;

-- Monthly Loan Trend View (Time Series)(Purpose: Track loan growth & seasonal risk)
CREATE VIEW vw_monthly_loan_trend AS
SELECT 
    DATE_FORMAT(Application_Date, '%Y-%m') AS Month,
    COUNT(*) AS Applications,
    SUM(Loan_Amount) AS Total_Loan,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Month
ORDER BY Month;

-- Income vs Default Behaviour View(Purpose: Understand financial stability impact)
CREATE VIEW vw_income_default_behavior AS
SELECT 
    CASE 
        WHEN Annual_Income < 400000 THEN 'Low Income'
        WHEN Annual_Income BETWEEN 400000 AND 800000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS Income_Group,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults,
    ROUND(AVG(Loan_Amount),2) AS Avg_Loan
FROM credit_risk_customers
GROUP BY Income_Group;

-- Loan Purpose Risk Analysis View(Purpose: Identify which loan types are risky/profitable)
CREATE VIEW vw_loan_purpose_risk_analysis AS
SELECT 
    Loan_Purpose,
    COUNT(*) AS Applications,
    SUM(Loan_Default) AS Defaults,
    ROUND(AVG(Loan_Amount),2) AS Avg_Loan_Amount,
    ROUND(SUM(Loan_Default) * 100.0 / COUNT(*), 2) AS Default_Rate
FROM  credit_risk_customers
GROUP BY Loan_Purpose;