# Human Resources Workforce Analysis

## 1. Project Overview

This project focuses on analyzing employee workforce data to uncover insights into workforce demographics, employee distribution, employment trends, and employee turnover.

The analysis was conducted using SQL for data cleaning and exploratory data analysis (EDA), followed by Microsoft Power BI to develop an interactive dashboard.

The goal is to transform workforce data into meaningful business insights that can support better human resource management and strategic decision-making.

## 2. Business Problem

Organizations need to understand their workforce composition, employee retention, and turnover patterns to make informed HR decisions.

However, without proper analysis, it can be difficult to identify workforce trends, understand employee demographics, and recognize departments with potentially higher employee turnover.

This project addresses these challenges by analyzing employee data to identify key workforce patterns and provide actionable recommendations for HR management.

## 3. Project Objectives

- Analyze workforce demographics, including gender, age groups, and race distribution.
- Examine employee distribution across departments, job titles, and geographical locations.
- Understand the difference between headquarters and remote employees.
- Evaluate employee turnover rates across departments.
- Analyze employment duration among terminated employees.
- Identify workforce growth and employee trends over time.
- Develop actionable recommendations to support HR decision-making.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data cleaning and exploratory data analysis |
| Microsoft Power BI | Data visualization and dashboard development |
| Microsoft Excel | Data inspection and supporting analysis |

## 5. Dataset

The project uses an HR workforce dataset containing employee-related information, including:

- Employee demographics
- Birth dates and hire dates
- Termination dates
- Gender and race
- Department and job title
- Employee location and state

The dataset was analyzed to understand workforce composition and employment patterns.

**Dataset Source and Privacy**

The original dataset was obtained from [Irene-arch's HR Dashboard MySQL & Power BI repository](https://github.com/Irene-arch/HR-Dashboard-MySQL-PowerBI).

A separate anonymized version is provided in this repository for demonstration and portfolio purposes. Direct employee identifiers and selected personal information have been removed or transformed to reduce privacy risks.

The published anonymized dataset is provided as a reference dataset and may not reproduce the exact results shown in the original SQL analysis and Power BI dashboard due to the transformation of birthdate values.

The original analysis and dashboard were developed using the source dataset.

## 6. Data Cleaning

Data cleaning was performed using MySQL to improve data quality and prepare the dataset for analysis.

Key steps included:

- Renaming columns for better readability.
- Inspecting column data types.
- Converting birthdate and hire date columns into appropriate date formats.
- Standardizing termination date values.
- Replacing blank termination dates with NULL values.
- Creating an age column using date calculations.
- Identifying employees below 18 years old for exclusion from relevant workforce analyses.

## 7. Exploratory Data Analysis (EDA)

SQL was used to investigate 11 business questions:

1. What is the gender breakdown of employees in the company?
2. What is the race and ethnicity breakdown of employees?
3. What is the age distribution of employees?
4. How many employees work at headquarters versus remote locations?
5. What is the average length of employment for terminated employees?
6. How does gender distribution vary across departments?
7. What is the distribution of job titles across the company?
8. Which department has the highest turnover rate?
9. What is the distribution of employees across locations by state?
10. How has the company's employee count changed over time?
11. What is the average employment tenure across departments?

## 8. Dashboard Preview

### Page 1: HR Workforce Overview

![HR Workforce Overview](Images/HR_Workforce_Overview.png)

This dashboard provides a high-level overview of workforce composition and employment trends.

Key visualizations:
- Gender Distribution
- Headquarters vs Remote Employees
- Net Employee Change Over Time
- Employees by State
- Race Distribution
- Average Length of Employment

### Page 2: HR Workforce Analysis

![HR Workforce Analysis](Images/HR_Workforce_Analysis.png)

This dashboard provides a deeper analysis of employee demographics and departmental turnover.

Key visualizations:
- Gender Distribution by Department
- Departmental Termination Rate
- Age Group Distribution
- Age Distribution by Gender

## 9. Key Business Insights

Based on the analysis and dashboard findings:

**1. Workforce Gender Distribution**

The workforce consists of approximately 8.9K male employees, 8.1K female employees, and 0.5K non-conforming employees, indicating a relatively balanced gender distribution between male and female employees.

**2. Workforce Location**

Approximately 74.97% of employees work at headquarters, while 25.03% work remotely. This indicates that the majority of the workforce operates from headquarters.

**3. Age Distribution**

The largest employee age groups are 25–34 and 35–44, indicating that the workforce is primarily concentrated within these age ranges.

**4. Departmental Turnover**

Auditing has the highest termination rate at 20.00%, followed by Legal at 17.06% and Training at 14.12%.

These departments may require further investigation to understand the factors contributing to employee turnover.

**5. Employment Duration**

Terminated employees have an average employment length of approximately 8.53 years, suggesting that employee departures are not limited to short-term employment.

**6. Workforce Trends**

The net employee change percentage shows an overall upward trend in the later years of the analyzed period, indicating improvements in workforce growth relative to annual hires.

## 10. Business Recommendations

Based on the findings, the following recommendations are proposed:

**1. Investigate High-Turnover Departments**

HR management should conduct further investigations into departments with higher termination rates, particularly Auditing, Legal, and Training.

Employee feedback, workload distribution, management practices, and career development opportunities could be examined to identify potential contributing factors.

**2. Strengthen Employee Retention Strategies**

Develop targeted employee retention initiatives, including career development programs, employee engagement activities, and regular feedback sessions.

**3. Improve Workforce Planning**

Use age distribution and workforce composition insights to support succession planning, recruitment strategies, and long-term workforce development.

**4. Evaluate Remote Work Effectiveness**

Assess employee productivity, engagement, and satisfaction across headquarters and remote working arrangements to support effective workforce management.

**5. Monitor Workforce Trends Regularly**

Establish regular HR reporting to monitor employee turnover, workforce growth, and demographic changes to support proactive decision-making.

## 11. Repository Structure

```text
Human-Resources-Workforce-Analysis/
│
├── Data/
│   └── HR_Employee_Data_Anonymized.csv
│
├── SQL/
│   ├── HR_Data_Cleaning.sql
│   └── HR_Data_Analysis.sql
│
├── PowerBI/
│   └── HR Workforce Analysis.pbix
│
├── Images/
│   ├── HR_Workforce_Overview.png
│   └── HR_Workforce_Analysis.png
│
└── README.md
```

## Conclusion

This project demonstrates the use of SQL and Power BI to transform HR workforce data into meaningful insights.

By combining data cleaning, exploratory data analysis, and interactive visualization, the analysis provides a foundation for understanding workforce composition, employee trends, and departmental turnover.

The findings and recommendations can help HR management identify potential workforce challenges and support more informed business decisions.
