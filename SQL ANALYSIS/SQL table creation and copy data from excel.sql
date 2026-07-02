create table superstore (
  row_id INT,
  order_id VARCHAR(20),
  order_date DATE,
  ship_date DATE,
  customer_name VARCHAR(100),
  segment VARCHAR(50),
  region VARCHAR(20),
  city VARCHAR(50),
  state VARCHAR(50),
  category VARCHAR(50),
  sub_category VARCHAR(50),
  product_name VARCHAR(200),
  sales DECIMAL(10,2),
  quantity INT,
  discount DECIMAL(4,2),
  profit DECIMAL(10,2)
)
select * from superstore;

ALTER TABLE superstore 
ADD ship_mode VARCHAR(25),
ADD customer_id VARCHAR(25),
ADD country VARCHAR(50),
ADD postal_code VARCHAR(20),
ADD product_id VARCHAR(25),
ADD profit_margin DECIMAL(10, 4), -- Profit Margin% ke liye
ADD order_month VARCHAR(20),
ADD discount_band VARCHAR(20);

ALTER TABLE superstore ALTER COLUMN profit_margin TYPE VARCHAR(20);


COPY superstore 
FROM 'E:\Projects-Data-Analyst-ML\Retail Sales Performance Analysis\Superstore_Excel_Exploration.csv'
DELIMITER ','
CSV HEADER;

SET DateStyle TO 'ISO, DMY';

copy superstore (row_id, order_id, order_date, ship_date, ship_mode, customer_id, customer_name, segment, country, city, state, postal_code, region, product_id, category, sub_category, product_name, sales, quantity, discount, profit, profit_margin, order_month, discount_band) 
FROM 'E:\Projects-Data-Analyst-ML\Retail Sales Performance Analysis\Superstore_Excel_Exploration.csv' 
DELIMITER ',' 
CSV HEADER
ENCODING 'WIN1252';

