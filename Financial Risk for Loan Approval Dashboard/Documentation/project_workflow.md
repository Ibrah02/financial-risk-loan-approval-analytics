# Project Workflow

## Financial Risk & Loan Approval Analytics Dashboard

## Project Overview

This project follows an end-to-end data analytics workflow, transforming raw loan application data into actionable lending insights using PostgreSQL, SQL, and Metabase.

The objective was to analyze borrower characteristics, approval patterns, and financial risk indicators to understand the factors influencing loan decisions.

---

# Workflow Stages

## 1. Data Collection

Source:

Financial Risk for Loan Approval dataset

Format:

CSV

Dataset size:

- 20,000 loan applications
- 35 analytical variables

The dataset contains borrower demographics, financial information, credit indicators, loan details, and approval outcomes.

---

# 2. Data Storage

Technology:

PostgreSQL

Process:

- Created a dedicated database
- Designed the loan applications table
- Imported the cleaned CSV dataset
- Verified successful loading of records

Database:

`financial_risk_db`

Main table:

`loan_applications`

---

# 3. Data Analysis Using SQL

SQL analysis was performed to answer key business questions:

## Executive Metrics

- Total loan applications
- Approved applications
- Approval rate
- Average loan amount
- Average credit score
- Average risk score

## Approval Analysis

Analysis performed on:

- Approval distribution
- Employment status
- Credit score categories
- Debt burden categories

## Risk Analysis

Explored:

- Risk segmentation
- High-risk borrower characteristics
- Relationship between financial indicators and approval outcomes

## Portfolio Analysis

Reviewed:

- Loan purpose trends
- Monthly application activity

---

# 4. Dashboard Development

Tool:

Metabase

The SQL outputs were transformed into interactive dashboard visualizations.

Dashboard components include:

- KPI cards
- Bar charts
- Distribution charts
- Trend analysis
- Analytical tables

---

# 5. Insights Generation

The final dashboard provides insights into:

- Lending activity
- Approval behaviour
- Borrower quality
- Risk exposure
- Portfolio composition

---

# 6. Future Improvements

Potential extensions:

- Machine learning model predicting loan approval probability
- Regression model predicting risk score
- Automated data pipeline
- Advanced credit risk monitoring