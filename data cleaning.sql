-- =========================================================
-- HR Attrition Analysis — SQL Data Cleaning & Exploration
-- Dataset: IBM HR Analytics Employee Attrition (Kaggle)
-- =========================================================

-- 1. Database & table setup
CREATE DATABASE hr_attrition;
USE hr_attrition;

CREATE TABLE employees (
    EmployeeNumber  INT PRIMARY KEY,
    Age INT,
    Attrition VARCHAR(5),
    BusinessTravel VARCHAR(30),
    DailyRate INT,
    Department VARCHAR(50),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(50),
    EnvironmentSatisfaction INT,
    Gender VARCHAR(10),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(50),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(20),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);

SELECT * FROM employees;

-- ---------------------------------------------------------
-- 2. Data cleaning / quality checks
-- ---------------------------------------------------------

-- Check for nulls (example: MonthlyIncome)
SELECT COUNT(*) - COUNT(MonthlyIncome) AS missing_income FROM employees;

-- Check for duplicate employee records
SELECT EmployeeNumber, COUNT(*)
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- Category sanity checks
SELECT DISTINCT Attrition FROM employees;
SELECT DISTINCT Department FROM employees;

-- ---------------------------------------------------------
-- 3. Analysis queries (used to validate dashboard metrics)
-- ---------------------------------------------------------

-- Overall attrition rate
SELECT 
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    COUNT(*) AS total,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS attrition_rate_pct
FROM employees;

-- Attrition rate by department
SELECT 
    Department,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY Department;

-- Attrition rate by overtime status
SELECT 
    OverTime,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY OverTime;

-- Attrition rate by income band
SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Low'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Mid'
        ELSE 'High'
    END AS income_band,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY income_band;

-- Headcount by income band (supporting context for the above)
SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Low'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Mid'
        ELSE 'High'
    END AS income_band,
    COUNT(*) AS total
FROM employees
GROUP BY income_band;

-- Average tenure and years since last promotion, by attrition status
SELECT 
    Attrition,
    AVG(YearsAtCompany) AS avg_tenure,
    AVG(YearsSinceLastPromotion) AS avg_since_promo
FROM employees
GROUP BY Attrition;

-- Attrition rate by job role (ranked highest to lowest)
SELECT 
    JobRole,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY JobRole
ORDER BY attrition_rate DESC;
