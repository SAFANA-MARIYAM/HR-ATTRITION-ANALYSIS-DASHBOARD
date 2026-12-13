# HR Attrition Analysis Dashboard

An interactive Power BI dashboard analyzing employee attrition patterns using the IBM HR Analytics dataset (Kaggle), with data cleaning performed in SQL.

## 📊 Overview

This project explores why employees leave an organization and what factors are most associated with attrition. It covers the full pipeline from raw data to an interactive dashboard: cleaning and validating the dataset in SQL, then modeling and visualizing it in Power BI.

## 🛠️ Tools Used

- **SQL** — data cleaning, quality checks, and exploratory queries used to validate dashboard metrics
- **Power BI** — data modeling, DAX measures, and dashboard design

## 📂 Repository Structure
├── README.md
├── INSIGHTS.docx          # Full written insights report
├── data cleaning.sql      # Table setup, cleaning checks, and analysis queries
├── HR ANALYTICS.pbix      # Power BI source file
└── HR ANALYTICS.pdf       # Static export of the dashboard

## 🧮 SQL

All table setup, data quality checks (nulls, duplicates, category validation), and exploratory queries used to cross-check the Power BI metrics are in [`data cleaning.sql`](./data%20cleaning.sql). This includes:

- Table creation and schema definition
- Null and duplicate checks
- Category sanity checks (e.g. distinct values for `Attrition`, `Department`)
- Attrition rate by department, overtime status, income band, and job role
- Average tenure and years since last promotion by attrition status

## 📁 Dataset

[IBM HR Analytics Employee Attrition & Performance](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) (Kaggle) — a fictional dataset created by IBM data scientists containing employee demographics, job role, compensation, tenure, and attrition status.

## 📈 Key Metrics

| Metric | Value |
|---|---|
| Total Employees | 1,470 |
| Total Attrition | 237 |
| Attrition Rate | 16.12% |
| Avg Tenure (Stayed) | 7.37 years |
| Avg Tenure (Left) | 5.13 years |

## 🔍 Dashboard Breakdown

- **Attrition Rate % by Job Role** — identifies which roles see the highest turnover (Sales Representative and Laboratory Technician top the list)
- **Attrition Rate % by Department** — compares attrition across Sales, HR, and R&D
- **Attrition Rate % by Income Band** — shows attrition is concentrated in lower income bands
- **Attrition Rate % by OverTime** — highlights a strong link between overtime and attrition
- **Avg Tenure (Stayed vs. Left)** — compares tenure for employees who stayed vs. left, split by overtime status

## 💡 Key Insights

See [INSIGHTS.docx](./INSIGHTS.docx) for the full write-up. Headline findings:

- Employees working overtime leave at a much higher rate than those who don't.
- Attrition skews heavily toward lower income bands.
- Sales Representatives and Laboratory Technicians have the highest attrition by job role.
- Employees who left had, on average, over 2 fewer years of tenure than those who stayed.

## 🚀 How It Was Built

1. **Data Cleaning (SQL)** — created the schema, checked for nulls and duplicates, validated categorical values, and ran exploratory queries to confirm attrition patterns ahead of dashboard design. See [`data cleaning.sql`](./data%20cleaning.sql).
2. **Dashboard Build (Power BI)** — built KPI cards, bar charts, and comparison visuals, with DAX measures for attrition rate and average tenure. See [`HR ANALYTICS.pbix`](./HR%20ANALYTICS.pbix) and the [PDF export](./HR%20ANALYTICS.pdf).

## 📬 Connect

Feel free to reach out if you have questions or feedback on this project.
