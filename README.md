# Retail Sales Performance Analysis

## Overview
This project presents a comprehensive analysis of retail sales performance using a sample superstore dataset. The project demonstrates an end-to-end data analytics workflow, starting from raw data, moving through data exploration and processing in Excel and SQL, and culminating in an interactive PowerBI dashboard for business intelligence insights.

## Project Structure

The repository is organized into the following key directories:

### 1. Raw Dataset
- **`Sample - Superstore.csv`**: The initial raw dataset containing sales, profit, customer, and product information.

### 2. Excel Analysis
- **`Superstore_Excel_Exploration.xlsx` / `Superstore_Excel_Exploration.csv`**: Initial data exploration, cleaning, and preparation performed using Microsoft Excel. This step involves adding calculated columns such as `profit_margin`, `order_month`, and `discount_band`.

### 3. SQL ANALYSIS
Contains SQL scripts used for deeper data querying and insight generation. The analysis was performed using PostgreSQL.
- **`SQL table creation and copy data from excel.sql`**: Script to define the `superstore` table schema and import data from the cleaned Excel CSV file.
- **`SQL Analysis.sql`**: Contains the core analytical queries:
  - **Region + Category Profitability Analysis**: Identifies the most and least profitable regions and product categories.
  - **Discount Band vs. Profit Analysis**: Evaluates how different discount levels impact overall profitability.
  - **Top 10 Customers**: Highlights the most valuable customers based on total sales.
  - **Monthly Sales Trend**: Tracks sales performance month over month.
- **CSV Exports**: Query results exported for reporting (`discount_impact.csv`, `monthly_sales_trend.csv`, `region_category_profitability.csv`, `top_10_customers.csv`).

### 4. Dashboard
- **`Retail Sales Performance Dashboard.pbix`**: An interactive Power BI dashboard that visualizes the insights derived from the SQL and Excel analysis, providing an intuitive interface for stakeholders to understand sales trends, profitability drivers, and customer behavior.

![Dashboard Preview](Dashboard/Images/Dashboard.png)

## Key Insights Explored
- Which regions and product categories yield the highest profit margins?
- How do varying discount strategies affect the bottom line?
- Who are the top revenue-generating customers?
- What are the seasonal trends in sales over time?

## Tools & Technologies Used
- **Excel**: Data cleaning, preprocessing, and preliminary exploration.
- **SQL (PostgreSQL)**: Database management, complex querying, and data aggregation.
- **Power BI**: Data visualization and interactive dashboard creation.
