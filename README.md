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

---

## 📊 Business Insights

### 1. Region & Category Profitability
- **West – Office Supplies** is the most profitable segment, generating **$52,609.89 in profit** at a margin of **23.82%** — the highest margin across all region-category combinations.
- **West – Technology** and **East – Technology** follow closely, with profits of **$44,303.98 (17.58%)** and **$47,462.12 (17.91%)** respectively, confirming that Technology and Office Supplies dominate profitability.
- **Furniture is a consistent underperformer** across all regions:
  - Central – Furniture recorded a **net loss of -$2,871.10 (-1.75% margin)** — the only segment running at a negative profit.
  - East – Furniture delivered a margin of just **1.46%**, indicating near-zero returns despite $208,291.17 in sales.
- The **Central region lags overall**, particularly in Furniture and Office Supplies, warranting a strategic pricing and cost review.

### 2. Discount Band vs. Profitability
- Orders with **no discount (0%)** average a profit of **$66.90** across 4,797 orders — a solid baseline.
- **Low discounts (1–10%)** yield the highest average profit of **$96.06**, suggesting that modest, targeted discounts can actually boost profitability by stimulating volume without eroding margins significantly.
- **Mid discounts (11–20%)** see a sharp drop to **$24.74 avg. profit**, signaling the beginning of margin erosion.
- **Heavy discounts (21–30%)** flip to a **loss of -$45.68 per order**, while discounts **above 30%** cause severe losses averaging **-$107.21 per order** across 1,166 orders — the largest single loss band by volume.
- **Key takeaway**: The current deep-discount strategy is directly destroying profitability. Discounts above 20% should be minimized or strictly controlled.

### 3. Top 10 Customers by Revenue
- **Sean Miller** is the top customer with **$25,043.07 in total sales**, followed by **Tamara Chand ($19,052.22)** and **Raymond Buch ($15,117.35)**.
- The top 10 customers collectively account for a significant portion of revenue, indicating a concentration of high-value buyers.
- Retaining and nurturing these customers through loyalty programs or personalized offerings would have a measurable impact on top-line growth.

### 4. Monthly Sales Trend
- Sales exhibit a clear **end-of-year surge**, with **November ($352,461.09)** and **December ($325,293.54)** being the two strongest months — likely driven by holiday-season demand.
- **September ($307,649.96)** is a standout mid-year peak, suggesting a back-to-school or Q3 business procurement cycle.
- **February ($59,751.26)** is the weakest month by a wide margin — nearly 6x lower than November — highlighting a significant seasonal dip in Q1 that requires targeted promotional strategies.
- Sales remain relatively stable from **May through August** ($147K–$159K range), before accelerating sharply into Q4.

---

## ✅ Conclusion

This end-to-end Retail Sales Performance Analysis of the Superstore dataset reveals critical patterns that have direct business implications:

1. **Office Supplies and Technology in the West and East regions** are the true profit engines of the business. Investment in inventory, marketing, and customer acquisition within these segments should be prioritized.

2. **Furniture, especially in the Central region, is a loss-making category** that needs urgent pricing optimization, cost restructuring, or consideration for strategic de-emphasis. Selling more furniture without addressing margins only scales the loss.

3. **The deep-discount strategy is counterproductive** — orders with 30%+ discounts average a loss of over $107 per transaction. Discount policies must be tightened, and discounts beyond 20% should require business justification.

4. **A small group of high-value customers (Top 10) drives a disproportionate share of revenue**. A customer retention and loyalty framework targeted at these segments can protect and grow revenue with lower acquisition costs.

5. **Seasonality is a dominant force**, with Q4 (especially November) generating peak sales. Businesses should align inventory, staffing, and marketing spend to capitalize on this window, while deploying counter-seasonal campaigns in Q1 to address the February slump.

Overall, the analysis underscores that **revenue alone is a misleading indicator of health** — profitability by segment, discount discipline, and customer retention are the real levers for sustainable retail growth.
