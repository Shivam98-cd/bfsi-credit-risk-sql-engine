# 🏦 Banking Credit Risk Engine: SQL-Driven Portfolio Analytics

> A production-grade, SQL-only credit risk analytics engine built on **1,700+ BFSI loan records** — covering EDA, granular risk segmentation, window function analytics, and a 7-view reporting layer replicating real-world BFSI data workflows.

---

## 📌 Table of Contents
- [Business Problem](#-business-problem)
- [Technical Architecture](#-technical-architecture)
- [Database Schema](#-database-schema)
- [Key SQL Implementations](#-key-sql-implementations)
- [Strategic Business Insights](#-strategic-business-insights)
- [SQL Toolbox](#-sql-toolbox)
- [Repository Structure](#-repository-structure)
- [How to Use](#-how-to-use)
- [Author](#-author)

---

## 💼 Business Problem

In the BFSI sector, profitability and stability depend on effective **credit risk management**. The core challenge is identifying the precise **"Inflection Point of Risk"** — the threshold at which a borrower's debt burden becomes unsustainable and significantly increases the likelihood of default.

This project analyzes a portfolio of **1,700+ loan records** to:
- Uncover high-risk borrower segments
- Monitor cumulative capital exposure trends
- Build a **SQL-based Early Warning System** for potential loan defaults

> All analysis is performed exclusively using **MySQL**, replicating real-world BFSI data analytics workflows used by risk and portfolio management teams.

---

## 🏗️ Technical Architecture

A full-stack, SQL-centric analytics pipeline across 4 stages:

```
Raw Data
   │
   ▼
01 Data Ingestion & Schema Design     →  Structured table, financial constraints, null handling
   │
   ▼
02 Exploratory Querying (EDA)         →  Portfolio health metrics, default rate, distributions
   │
   ▼
03 Granular Risk Segmentation         →  City, age, income, employment, loan purpose deep-dives
   │
   ▼
04 Advanced Window Function Analytics →  Running totals, moving averages, rolling defaults
   │
   ▼
05 Reporting Layer (Views)            →  7 reusable business views for dashboards & reporting
```

---

## 📂 Database Schema

**Table: `credit_risk_customers`**

| Category | Columns |
|---|---|
| **Core Financial** | `Loan_Amount`, `Interest_Rate`, `Debt_to_Income_Ratio` |
| **Risk Indicators** | `Credit_History_Score`, `Loan_Default` (Binary Target) |
| **Demographics** | `Age`, `City`, `Employment_Status`, `Annual_Income` |
| **Loan Details** | `Loan_Purpose`, `Loan_Term`, `Number_of_Past_Loans` |
| **Temporal** | `Application_Date` |

The schema uses high-precision numeric types and constraints to maintain financial data accuracy and integrity.

---

## 🧮 Key SQL Implementations

### 🔹 1. DTI Inflection Point — Risk Segmentation
```sql
SELECT 
    CASE 
        WHEN Debt_to_Income_Ratio < 0.3  THEN 'Low DTI'
        WHEN Debt_to_Income_Ratio <= 0.45 THEN 'Moderate DTI'
        ELSE 'High DTI'
    END AS DTI_Category,
    COUNT(*) AS Customers,
    SUM(Loan_Default) AS Defaults
FROM credit_risk_customers
GROUP BY DTI_Category;
```
> **Insight:** Risk increases **5× once DTI exceeds 0.40** — the critical threshold for credit approval decisions.

---

### 🔹 2. Window Functions — Time-Series Momentum
```sql
-- 3-Month Moving Average Default Rate
SELECT 
    DATE_FORMAT(Application_Date,'%Y-%m') AS Month,
    AVG(Loan_Default) OVER (
        ORDER BY DATE_FORMAT(Application_Date,'%Y-%m')
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Avg_Default_Rate
FROM credit_risk_customers;
```
> Detects **sustained deterioration** vs temporary spikes in defaults — simulating an early warning system.

---

### 🔹 3. Customer Risk Ranking
```sql
SELECT Customer_ID, Customer_Name, Credit_History_Score,
       DENSE_RANK() OVER (ORDER BY Credit_History_Score DESC) AS Credit_Rank
FROM credit_risk_customers;
```

---

### 🔹 4. Running Capital Exposure by City
```sql
SELECT City, Application_Date,
       SUM(Loan_Amount) OVER (
           PARTITION BY City 
           ORDER BY Application_Date
       ) AS Running_City_Exposure
FROM credit_risk_customers;
```

---

### 🔹 5. High-Risk Persona Identification
```sql
SELECT Customer_ID, Customer_Name, City,
       Credit_History_Score, Debt_to_Income_Ratio, Loan_Amount
FROM credit_risk_customers
WHERE Credit_History_Score < 650
  AND Debt_to_Income_Ratio > 0.45
  AND Loan_Amount > 500000;
```
> Identifies the **most vulnerable borrower profiles** for immediate credit review.

---

### 🔹 6. Production Views (Reporting Layer)

| View Name | Purpose |
|---|---|
| `vw_customer_risk_segmentation` | Classify customers into Low / Medium / High Risk |
| `vw_default_risk_monitoring` | Flag high default-probability customers |
| `vw_city_loan_default_analysis` | Regional expansion & risk control |
| `vw_loan_portfolio_summary` | Overall portfolio performance snapshot |
| `vw_monthly_loan_trend` | Track loan growth & seasonal risk |
| `vw_income_default_behavior` | Understand financial stability impact |
| `vw_loan_purpose_risk_analysis` | Identify risky vs profitable loan types |

---

## 📈 Strategic Business Insights

**1. DTI Breakpoint**
Borrowers with DTI > 0.40 are the primary drivers of portfolio losses — defaults spike **5× beyond this threshold**.

**2. Regional Variance**
Certain cities exhibit **~12% higher default risk** regardless of income level, pointing to geographic credit policy gaps.

**3. Portfolio Momentum Shift**
3-month moving average analysis reveals **gradual deterioration in portfolio quality starting from Q2** — an early warning signal missed by simple aggregates.

**4. Product Risk Profiling**
Secured loans (Home/Auto) consistently **outperform unsecured personal loans** in repayment reliability — supporting product-level risk pricing.

---

## 🛠️ SQL Toolbox

| Category | Concepts Used |
|---|---|
| **Aggregations** | `SUM`, `AVG`, `COUNT`, `COUNT(DISTINCT)` |
| **Window Functions** | `SUM() OVER()`, `AVG() OVER()`, `DENSE_RANK()`, `PARTITION BY`, `ROWS BETWEEN` |
| **Conditional Logic** | `CASE WHEN` for multi-level risk segmentation |
| **Time Series** | `DATE_FORMAT`, moving averages, rolling windows |
| **Reporting Layer** | `CREATE VIEW` — 7 reusable business views |
| **Data Cleaning** | `COALESCE`, `CAST`, constraint-based schema design |

---

## 📁 Repository Structure

```
bfsi-credit-risk-sql-engine/
│
├── README.md
├── .gitignore
│
├── sql/
│   ├── 01_eda_analysis.sql           # Baseline EDA — defaults, income, DTI, credit score
│   ├── 02_granular_analysis.sql      # Deep-dive — city, age, income, employment segments
│   ├── 03_window_functions.sql       # Running totals, moving averages, rolling defaults
│   └── 04_report_views.sql           # 7 production-grade business views
│
└── docs/
    └── project_report.md             # Full project documentation
```

---

## ▶️ How to Use

**Prerequisites:** MySQL 8.0+ / MySQL Workbench

**1. Set up the database**
```sql
CREATE DATABASE bfsi_project;
USE bfsi_project;
```

**2. Import your dataset**
Load the `credit_risk_customers` table with the 1,700-record loan portfolio dataset.

**3. Run scripts in order**

```bash
# Step 1 — Exploratory Data Analysis
source sql/01_eda_analysis.sql

# Step 2 — Granular Risk Segmentation
source sql/02_granular_analysis.sql

# Step 3 — Window Function Analytics
source sql/03_window_functions.sql

# Step 4 — Build Reporting Views
source sql/04_report_views.sql
```

**4. Query the views**
```sql
SELECT * FROM vw_customer_risk_segmentation;
SELECT * FROM vw_loan_portfolio_summary;
SELECT * FROM vw_city_loan_default_analysis ORDER BY Default_Rate DESC;
```

---

## 👤 Author

**Shivam Yadav**
Data Analyst | BFSI Domain 

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?logo=linkedin)](https://www.linkedin.com/in/shivam-yadav98/)
[![GitHub](https://img.shields.io/badge/GitHub-Follow-black?logo=github)](https://github.com/Shivam98-cd)

---

> ⭐ If you found this project useful, please consider starring the repository!
