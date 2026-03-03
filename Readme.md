# E-Commerce Sales & Customer Analytics Platform

## Project Overview

This project is an end-to-end E-commerce Sales Analytics system built using:

- Python (Data Cleaning & Preparation)
- SQL Server (Relational Database & Advanced SQL)
- Power BI (Interactive Dashboard & KPI Reporting)

The goal of this project is to simulate a real-world business analytics workflow for an e-commerce company and generate actionable business insights from transactional data.

---

## Business Problem

The management team wants to understand:

- Which products generate the highest revenue?
- Who are the most valuable customers?
- What is the monthly revenue trend?
- What is the repeat purchase rate?
- Which customers are at churn risk?
- How is revenue distributed across countries?

This project answers all of these using structured SQL analysis and interactive dashboards.

---

## Data Pipeline Architecture

1 Raw dataset (5 lakh+ records)  
2 Data cleaning using Python (Pandas)  
3 Relational modeling in SQL Server  
4 Advanced SQL business analysis  
5 Power BI dashboard development  

---

## Data Cleaning (Python)

- Removed cancelled invoices
- Removed null CustomerIDs
- Handled negative/zero pricing issues
- Created Revenue column (Quantity × UnitPrice)
- Removed duplicates
- Validated monthly revenue trends
- Exported structured CSV files for SQL ingestion

Final cleaned dataset: **397,884 transactions**

---

## Database Design (SQL Server)

### Tables Created:

- Customers  
- Products  
- Orders  
- Order_Items  

### Relationships:

- Orders → Customers (FK)
- Order_Items → Orders (FK)
- Order_Items → Products (FK)

Primary keys and foreign keys were enforced after data validation.

---

## Key SQL Analytics Performed

- Total Revenue Calculation
- Monthly Revenue Trend
- Revenue by Country
- Top 10 Products by Revenue
- Customer Lifetime Value (CLV)
- Repeat Customer Rate (65%)
- Churn Risk Analysis (Customers inactive > 90 days)
- Revenue Contribution Percentage (Pareto Analysis)
- Ranking Customers using Window Functions
- Growth Percentage using LAG()

Advanced SQL concepts used:

- JOIN
- GROUP BY
- HAVING
- CTE (Common Table Expressions)
- Window Functions (RANK, LAG)
- Aggregations
- Subqueries
- Date Functions
- Percent Calculations

---

## Power BI Dashboard Pages

### 1 Executive Overview
- Total Revenue
- Total Orders
- Total Customers
- Average Order Value
- Repeat Rate
- Monthly Revenue Trend
- Revenue by Country
- Top Products

### 2 Customer Analytics
- Top 10 Customers by Revenue
- Orders per Customer
- Customers at Churn Risk
- Revenue Distribution

### 3 Product Intelligence
- Top Products by Revenue
- Top Products by Quantity
- Revenue vs Quantity (Scatter Analysis)

---

## Key Business Insights

- 65% of customers are repeat buyers.
- 26% of customers generate 80% of revenue (Pareto principle).
- United Kingdom contributes ~80% of total revenue.
- Peak sales occurred in November 2011.
- Only 2–3% of customers are high-value customers but contribute significantly.
- ~33% of customers are at churn risk.

---

## Tools & Technologies

- Python (Pandas, Jupyter)
- SQL Server
- Power BI
- GitHub

---

## Project Structure

Ecommerce-Analytics-Project/
│
├── SQL/
│   └── ecommerce_analysis.sql
│
├── Dashboard/
│   └── Ecommerce_Sales_Analytics.pbix
│
├── Data/
│   └── data_cleaning.ipynb
│
└── README.md

## Dataset Source

The original e-commerce transaction dataset used in this project can be downloaded from:

**Online Retail Transaction Data** (Kaggle)  
https://www.kaggle.com/datasets/thedevastator/online-retail-transaction-data

*(Note: The raw dataset itself is not included in this repository due to file size limitations.)*

---

## Conclusion

This project demonstrates:

- End-to-end data analysis workflow
- Strong SQL proficiency
- Business-focused analytical thinking
- Dashboard design and storytelling
- Practical understanding of customer behavior & revenue analysis

---

## Author

Surendra Reddy  
Aspiring Data Analyst
