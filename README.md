Retail Sales Analysis using SQL

Project Overview

This project demonstrates how SQL can be used to clean, explore, and analyze retail sales data. 
The objective is to simulate real-world business analysis by writing SQL queries that answer important business questions and generate actionable insights.
The project covers the complete workflow, from database creation and data cleaning to exploratory data analysis (EDA) and business reporting.

Objectives
Create a retail sales database and import sales data
Perform data cleaning by identifying and removing missing values
Explore the dataset using SQL
Analyze customer purchasing behavior
Generate business insights using SQL queries
Practice SQL concepts commonly used by Data Analysts

Tools & Technologies
SQL
PostgreSQL (or MySQL, SQL Server—whichever you used)
Git & GitHub

| Column         | Description             |
| -------------- | ----------------------- |
| transaction_id | Unique transaction ID   |
| sale_date      | Date of purchase        |
| sale_time      | Time of purchase        |
| customer_id    | Customer identifier     |
| gender         | Customer gender         |
| age            | Customer age            |
| category       | Product category        |
| quantity       | Quantity purchased      |
| price_per_unit | Price of each item      |
| cogs           | Cost of Goods Sold      |
| total_sale     | Total transaction value |





Data Cleaning

Performed the following cleaning steps:

Checked total number of records
Identified NULL values
Removed records containing missing values
Verified data integrity before analysis



Exploratory Data Analysis (EDA)

Performed SQL queries to understand the dataset, including:

Total number of sales records
Number of unique customers
Product categories available
Data quality checks




Business Questions Solved

This project answers the following business questions using SQL:

1 Retrieve all sales made on 2022-11-05
2 Find Clothing sales where quantity sold is greater than 4 during November 2022
3 Calculate total sales for each product category
4 Find the average age of customers purchasing Beauty products
5 Retrieve transactions where total sales exceeded 1000
6 Count transactions by gender and product category
7 Calculate average monthly sales and identify the best-selling month of each year
8 Identify the Top 5 customers based on total sales
9 Count unique customers purchasing from each category
10 Classify orders into Morning, Afternoon, and Evening shifts based on sale time
