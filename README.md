# HR Analytics: Employee Attrition and Workforce Insights
### SQL Project | MySQL | HR Domain

## Project Overview

This project simulates a real-world HR analytics scenario for a mid-size company called TalentCo.
As an HR Analyst, the goal is to use SQL to answer critical business questions around:

- Workforce headcount and diversity
- Employee attrition patterns
- Salary and compensation benchmarks
- Performance and attendance risk

## Project Structure

- 01_schema_and_data.sql — Database creation, table design, and sample data (30 employees)
- 02_analysis_queries.sql — 15 business questions with SQL solutions
- README.md — Project documentation

## Database Design

5 related tables connected via foreign keys:

- departments — Department name and head
- employees — Demographics, role, status, tenure
- salaries — Base salary and bonus
- performance_reviews — Annual rating and score
- attendance — Days present, absent, total working days

## 15 Business Questions Answered

Section A — Workforce Overview
- Headcount per department
- Gender diversity breakdown
- Active vs Resigned employees
- Employees hired after 2022
- Average age per department

Section B — Attrition Analysis
- Attrition rate per department
- Average tenure of resigned employees
- Did resigned employees have low performance?
- Early attrition — who resigned within 2 years?

Section C — Salary and Compensation
- Average, min, max salary per department
- Top 5 highest paid active employees
- Total salary cost per department

Section D — Performance and Attendance
- Attendance categorisation — Excellent, Good, At Risk
- Employees above company average performance score
- Combined risk report — low performance AND poor attendance

## SQL Concepts Used

SELECT, WHERE, GROUP BY, ORDER BY, JOINs, CASE WHEN, DATEDIFF, Subqueries, CTEs, Aggregate functions

## Key Insights

1. Engineering has the highest attrition rate
2. Most early resignations came from Support and Engineering
3. Employees with poor attendance also had low performance scores
4. Regional Sales Head and Solution Architect are highest paid — high retention risk


## About Me

Aiswarya Rani K
MBA in HR and Marketing | IBM BI Analyst Certificate (Coursera 2026)
Aspiring HR Analyst | Skills: SQL, Excel, Power BI
Kerala, India
Source: Kaggle — publicly available dataset
Owner: IBM (uploaded to Kaggle for public use)
