# Retail-Sales-Analysis-PostgreSQL
An end-to-end PostgreSQL project analysing 1,997 cleaned retail transactions to uncover sales trends, customer behaviour, product category performance and business insights.
# Retail Sales Analysis | PostgreSQL

## 1. Project Overview

This is an end-to-end SQL data analytics project using PostgreSQL to analyse retail transaction data and identify meaningful business insights.

The project explores sales performance, customer purchasing behaviour, product category trends, monthly revenue and transaction timing.

### Project Highlights

| Metric | Details |
|---|---|
| Original Records | 2,000 |
| Cleaned Records | 1,997 |
| Product Categories | 3 |
| Analysis Period | January 2022 – December 2023 |
| Business Questions | 10 |
| Database | PostgreSQL |

## 2. Tools & Technologies

- PostgreSQL
- SQL
- Aggregate Functions
- Common Table Expressions (CTEs)
- Window Functions
- CASE Statements
- Data Cleaning and Exploratory Data Analysis

## 3. Dataset Description

The dataset contains 2,000 retail transactions across 11 columns:

- Transaction ID
- Sale Date
- Sale Time
- Customer ID
- Gender
- Age
- Category
- Quantity
- Price Per Unit
- Cost of Goods Sold (COGS)
- Total Sale

The dataset includes three product categories: Electronics, Clothing and Beauty.

## 4. Data Cleaning

The following data cleaning operations were performed:

- Identified records containing NULL values.
- Removed 3 incomplete transactions.
- Standardized gender values from M and F to Male and Female.
- Verified the cleaned dataset.

**Final dataset: 1,997 clean transactions.**

## 5. Business Questions Solved

1. Retrieve all transactions made on November 5, 2022.
2. Identify Clothing transactions with quantities greater than 2 during November 2022.
3. Calculate total sales revenue and transaction count for each product category.
4. Find the average age of customers purchasing Beauty products.
5. Retrieve transactions where total sales exceeded 1,000.
6. Analyse transactions by gender and product category.
7. Identify the best-selling month in each year.
8. Find the top 5 customers based on total sales.
9. Calculate unique customers in each product category.
10. Analyse transactions across Morning, Afternoon and Evening shifts.

## 6. Key Business Insights

- **Revenue Performance:** Electronics generated the highest total revenue.
- **Customer Reach:** Clothing attracted the highest number of unique customers.
- **Seasonal Trends:** December was the best-performing sales month in both 2022 and 2023.
- **Customer Behaviour:** The analysis identified the five highest-spending customers.
- **Transaction Timing:** Evening hours recorded the highest order volume.
- **Beauty Customers:** The average customer age in the Beauty category was 40.39 years.

## 7. Business Recommendations

- Focus on Electronics to strengthen revenue generation.
- Use cross-selling strategies between Electronics and Clothing.
- Plan inventory and promotional campaigns ahead of December.
- Optimize employee staffing during evening peak hours.
- Introduce loyalty rewards for high-value customers.

## 8. Project Files

- `Queries.sql` – SQL queries used for data cleaning and analysis.
- `SQL - Retail Sales Analysis.csv` – Retail sales dataset.
- Project report files – Detailed documentation of the analysis.

## 9. Conclusion

This project demonstrates how PostgreSQL can transform raw retail transaction data into meaningful business insights.

By applying data cleaning, aggregation, Common Table Expressions and window functions, I analysed sales trends, customer behaviour and product category performance to support data-driven business decisions.

---

**Project Type:** Data Analytics | SQL | Retail Sales Analysis

**Database:** PostgreSQL
