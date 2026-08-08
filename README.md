# HR Analytics – Employee Attrition Analysis

## Project Overview

This project analyzes employee data to identify patterns related to employee attrition, salary, job roles, departments, overtime, age, and years of experience.

The project was developed as a Data Analyst portfolio project using Google Sheets, DB Browser for SQLite, SQLite, SQL, and Power BI.

The main goal is to transform raw employee data into meaningful business insights and understand employee turnover and workforce characteristics.

---

## Dataset

**Dataset:** IBM HR Analytics Employee Attrition & Performance

The dataset contains employee-level information such as:

- Employee Number
- Department
- Job Role
- Age
- Gender
- Monthly Income
- Job Level
- Total Working Years
- Years at Company
- OverTime
- Attrition
- And other employee-related attributes

---

## Tools Used

| Tool | Purpose |
|---|---|
| Google Sheets | Data cleaning and preparation |
| DB Browser for SQLite | Database management and SQL analysis |
| SQLite | Data storage and querying |
| Power BI | Data visualization and dashboard creation |

---

## Project Workflow

The project was completed through the following workflow:

**Raw Dataset → Google Sheets → SQLite → SQL Analysis → Power BI Dashboard**

### 1. Data Cleaning – Google Sheets

The raw dataset was imported into Google Sheets and prepared for analysis.

Main preparation steps included:

- Reviewing the dataset structure
- Checking columns and data types
- Checking for missing values
- Cleaning and preparing the dataset
- Preparing the final dataset for database analysis

The cleaned dataset was then exported as a CSV file.

---

### 2. Database – SQLite

The cleaned CSV file was imported into SQLite using **DB Browser for SQLite**.

A table named `Employees` was created and used for the analysis.

SQLite was used to store the cleaned employee data and execute SQL queries.

---

### 3. SQL Analysis

SQL was used to analyze employee characteristics, salary patterns, and attrition.

### General Employee Analysis

- Total number of employees
- Employee count by department
- Employee count by job role
- Employee count by age
- Employee count by gender

### Attrition Analysis

- Total employees who left the company
- Overall attrition rate
- Attrition rate by department
- Attrition rate by job role
- Attrition rate by overtime status

### Salary Analysis

- Average salary by department
- Average salary by job role
- Average salary by overtime status
- Maximum and minimum salary by department
- Employees earning above their department average salary

### Advanced SQL Analysis

The project also includes advanced SQL techniques:

- Subqueries
- Correlated subqueries
- Common Table Expressions (CTEs)
- Window Functions
- `RANK()`
- `ROW_NUMBER()`
- `PARTITION BY`

Advanced analysis includes:

- Highest-paid employee(s) within each department
- Employees earning below their department average who left the company
- Department average salary using a CTE
- Employee count and average salary by department using a CTE
- Salary ranking within each department
- Department average salary with employee details
- Department employee count with employee details
- Top 3 highest-paid employees per department

---

## Power BI Dashboard

The cleaned dataset was imported into Power BI to create an interactive HR analytics dashboard.

The dashboard contains two pages.

### Page 1 – HR Analytics

**Employee Attrition Overview**

Key elements:

- Total Employees
- Employees Left
- Attrition Rate
- Average Salary
- Attrition Rate by Department
- Attrition Rate by Job Role
- Attrition Rate by OverTime
- Employee Age Distribution

Interactive filters:

- Department
- Job Role
- Gender
- OverTime

### Page 2 – Salary & Employee Analysis

Key elements:

- Average Salary by Department
- Average Salary by Job Role
- Employees by Years at Company
- Monthly Income Distribution
- Employee Details

The Employee Details table includes:

- Employee Number
- Department
- Job Role
- Job Level
- Monthly Income
- Age
- Total Working Years
- Years at Company
- OverTime
- Attrition

Interactive filters:

- Department
- Job Role
- Gender
- OverTime

---

## Dashboard Preview

### Page 1 – HR Analytics

![HR Analytics Dashboard - Page 1](images/hr_analytics_page1.png)

### Page 2 – Salary & Employee Analysis

![Salary & Employee Analysis Dashboard - Page 2](images/hr_analytics_page2.png)

---

## Key Business Questions

The analysis focuses on questions such as:

- How many employees have left the company?
- What is the overall employee attrition rate?
- Which departments have the highest attrition rates?
- Which job roles have higher attrition?
- How does overtime relate to employee attrition?
- Which departments have the highest average salaries?
- Which job roles have the highest average salaries?
- Which employees earn above their department average?
- Which employees earn below their department average and have left the company?
- How is monthly income distributed across employees?
- How many years do employees typically stay at the company?
- Who are the highest-paid employees within each department?

---

## Project Structure

```text
HR-Analytics-Project/
│
├── data/
│   └── HR_Analytics_Cleaned.csv
│
├── images/
│   ├── hr_analytics_page1.png
│   └── hr_analytics_page2.png
│
├── sql/
│   └── HR_Analytics_SQL.sql
│
├── powerbi/
│   └── HR_Analytics.pbix
│
└── README.md
```

---
## License

This project is intended for educational and portfolio purposes.

The dataset used in this project is the IBM HR Analytics Employee Attrition & Performance dataset. Dataset ownership and licensing remain with the original dataset provider.

The SQL analysis, Power BI dashboard, data preparation work, and documentation in this repository are part of this portfolio project.
