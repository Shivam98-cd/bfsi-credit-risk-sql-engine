-- Granular BFSI Risk Analysis
SELECT *
FROM credit_risk_customers
WHERE Credit_History_Score < 650
  AND Debt_to_Income_Ratio > 0.45;
-- City Wise Risk Profiling
SELECT City,
       COUNT(*) AS Total_Customers,
       SUM(Loan_Default) AS Defaults,
       ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Rate
FROM credit_risk_customers
GROUP BY City
ORDER BY Default_Rate DESC;
-- Age Group + Income Risk Interaction
SELECT 
    CASE 
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 45 THEN 'Mid Age'
        ELSE 'Senior'
    END AS Age_Group,
    CASE 
        WHEN Annual_Income < 400000 THEN 'Low Income'
        WHEN Annual_Income BETWEEN 400000 AND 800000 THEN 'Mid Income'
        ELSE 'High Income'
    END AS Income_Group,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Age_Group, Income_Group;

-- City + Employment Combined Risk
SELECT City, Employment_Status,
       COUNT(*) AS Customers,
       SUM(Loan_Default) AS Defaults,
       ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Rate
FROM credit_risk_customers
GROUP BY City, Employment_Status
ORDER BY Default_Rate DESC; 

-- Credit Score vs Loan Amount Risk Matrix
SELECT 
    CASE 
        WHEN Credit_History_Score < 600 THEN 'Poor'
        WHEN Credit_History_Score BETWEEN 600 AND 750 THEN 'Average'
        ELSE 'Good'
    END AS Credit_Category,
    CASE 
        WHEN Loan_Amount < 200000 THEN 'Small Loan'
        WHEN Loan_Amount BETWEEN 200000 AND 600000 THEN 'Medium Loan'
        ELSE 'Large Loan'
    END AS Loan_Size,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Credit_Category, Loan_Size;

-- Repeat Borrowers vs Default Behavior
SELECT Number_of_Past_Loans,
       COUNT(*) AS Customers,
       SUM(Loan_Default) AS Defaults,
       ROUND(SUM(Loan_Default)/COUNT(*)*100,2) AS Default_Rate
FROM credit_risk_customers
GROUP BY Number_of_Past_Loans;

-- Monthly + City Granular Trend
SELECT City,
       DATE_FORMAT(Application_Date,'%Y-%m') AS Month,
       COUNT(*) AS Loans,
       SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY City, Month
ORDER BY City, Month;

-- High-Risk Persona Identification (Advanced)
SELECT Customer_ID, Customer_Name, City,
       Credit_History_Score, Debt_to_Income_Ratio, Loan_Amount
FROM credit_risk_customers
WHERE Credit_History_Score < 650
  AND Debt_to_Income_Ratio > 0.45
  AND Loan_Amount > 500000;


-- Income vs Default Analysis
SELECT 
    CASE 
        WHEN Annual_Income < 400000 THEN 'Low Income'
        WHEN Annual_Income BETWEEN 400000 AND 800000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS Income_Group,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Income_Group;
-- Time Series Analysis
SELECT DATE_FORMAT(Application_Date,'%Y-%m') AS Month,
       COUNT(*) AS Loans_Issued,
       SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY Month
ORDER BY Month;

-- Risk Categories
SELECT Customer_ID, Customer_Name,
       CASE 
           WHEN Credit_History_Score < 600 THEN 'High Risk'
           WHEN Credit_History_Score BETWEEN 600 AND 750 THEN 'Medium Risk'
           ELSE 'Low Risk'
       END AS Risk_Category
FROM credit_risk_customers;
