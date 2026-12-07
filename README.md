# E-commerce Retail Sales Analysis Using SQL

## Project Overview
This project analyzes retail transaction data using SQL to identify sales trends, customer purchasing patterns, product category performance, and profitability insights.

## Dataset
The dataset contains 2,000 retail transactions and 11 columns.

| Column | Description |
|---|---|
| transactions_id | Unique transaction identifier |
| sale_date | Date of transaction |
| sale_time | Time of transaction |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantiy | Quantity purchased (source column spelling) |
| price_per_unit | Price per unit |
| cogs | Cost of goods sold |
| total_sale | Total transaction sales |

The original dataset is included as `SQL - Retail Sales Analysis.csv`.

## Project Objectives
- Inspect and understand the retail sales dataset.
- Clean and prepare the data for analysis.
- Explore transaction, customer, category, and sales information.
- Answer 35 business questions using SQL.
- Derive insights about revenue, customer behavior, product categories, and sales patterns.

## SQL Skills Demonstrated
- Database and table creation
- Data inspection and cleaning
- Filtering with `WHERE`
- Aggregations using `SUM`, `COUNT`, and `AVG`
- Grouping with `GROUP BY` and filtering groups with `HAVING`
- Sorting and limiting results
- Conditional logic with `CASE`
- Date and time analysis
- Common Table Expressions (CTEs) and subqueries (where used in the project)

## Repository Files
1. `README.md` — Project documentation
2. `SQL - Retail Sales Analysis.csv` — Original dataset
3. `Retail_Sales_Analysis.sql` — SQL analysis script containing the data preparation and business analysis queries

## Project Folder
The complete project is also organized under [`Projects/Ecommerce-Retail-Sales-SQL-Analysis/`](Projects/Ecommerce-Retail-Sales-SQL-Analysis/), including its documentation, original dataset, and SQL analysis script.

## How to Run
1. Open PostgreSQL or another SQL environment compatible with the script.
2. Import the CSV dataset into your SQL environment and create the required table.
3. Open `Retail_Sales_Analysis.sql` and run the data preparation and analysis queries in sequence.

## Notes
The source dataset column is spelled `quantiy`; queries should use that exact name unless the column is renamed in the SQL script. The SQL script contains the project's numbered queries.

## Author
Sandip Sopan Nale
