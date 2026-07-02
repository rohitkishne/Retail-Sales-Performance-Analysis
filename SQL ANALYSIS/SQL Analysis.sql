--Query 1 - Region + Category Profitability Analysis
select region, category,
	sum(sales) as total_sales,
	sum(profit) as total_profit,
	concat((ROUND(sum(profit)/sum(sales)*100,2)),'%') as profit_margin_pct
from superstore
group by region, category
order by total_profit desc;

---------------------------------------------------------------
--Query 2 - Discount band vs Profit Analysis
SELECT
	Case
		WHEN discount = 0 THEN '0%'
		WHEN discount <= 0.1 THEN '1-10%'
		WHEN discount <= 0.2 THEN '11-20%'
		WHEN discount <= 0.3 THEN '21-30%'
		ELSE '30%+'
	END as discound_band,
	round(avg(profit),2) as avg_profit,
	count(*) as order_count
from superstore
Group by discount,discount_band
Order by discount_band;

SELECT discount_band,
	round(avg(profit),2) as avg_profit,
	count(*) as order_count
from superstore
Group by discount_band
Having discount_band is not null
Order by discount_band;

---------------------------------------------------------------
--Query 3 - Top 10 Customers
Select customer_name, 
	Sum(sales) as total_sales
from superstore
group by customer_name
order by total_sales desc
limit 10;

---------------------------------------------------------------
--Query 4 - Monthly Sales Trend
Select TO_CHAR(order_date, 'Month') as month,
	sum(sales) as monthly_sales
from superstore
group by month, Extract(Month from order_date)
order by Extract(Month from order_date);




