CREATE DATABASE chocolate_sales;
USE chocolate_sales;

SELECT COUNT(*) FROM product;
SELECT COUNT(*) FROM celender;
SELECT COUNT(*) FROM customer;
SELECT COUNT(*) FROM store;
SELECT COUNT(*) FROM sales;


SELECT 'sales'    AS table_name, COUNT(*) AS total_rows FROM sales
UNION ALL
SELECT 'product',  COUNT(*) FROM product
UNION ALL
SELECT 'store',    COUNT(*) FROM store
UNION ALL
SELECT 'customer', COUNT(*) FROM customer
UNION ALL
SELECT 'celender', COUNT(*) FROM celender;

#total revanue & profit 

SELECT round(SUM(revenue),2) AS total_revenue, round(SUM(profit),2) AS total_profit FROM sales;

#Average unit price and discount
SELECT ROUND(AVG(unit_price),2) AS avg_price, ROUND(AVG(discount),2) AS avg_discount FROM sales;

#Total number of orders
SELECT COUNT(*) AS total_orders FROM sales;

#MAX and MIN revenue
SELECT MAX(revenue) AS max_revenue, MIN(revenue) AS min_revenue FROM sales;

#Total quantity sold
SELECT round(SUM(quantity),2) AS total_quantity FROM sales;


#Revenue by product top 5

SELECT product_id, ROUND(SUM(revenue),2) AS total_revenue
FROM sales
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 5;

#Revenue by month

SELECT MONTH(order_date) AS month, ROUND(SUM(revenue),2) AS total_revenue
FROM sales
GROUP BY month
ORDER BY month;

#Revenue by category 

DESCRIBE product;

ALTER TABLE product 

CHANGE COLUMN `ï»¿product_id` product_id VARCHAR(10);

SELECT p.category, ROUND(SUM(s.revenue),2) AS total_revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;


#Profit by country 

DESCRIBE store;

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'store' 
AND TABLE_SCHEMA = 'chocolate_sales';

ALTER TABLE store
CHANGE COLUMN `ï»¿store_id` store_id VARCHAR(10);



SELECT st.country, ROUND(SUM(s.profit),2) AS total_profit
FROM sales s
JOIN store st ON s.store_id = st.store_id
GROUP BY st.country
ORDER BY total_profit DESC;



#Profit margin by category

SELECT p.category,
ROUND(SUM(s.profit)/SUM(s.revenue)*100,2) AS profit_margin_pct
FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY profit_margin_pct DESC;

-------------------------------------------------------------------------------------------











































USE chocolate_sales;

USE chocolate_sales;
DROP TABLE sales;

CREATE TABLE sales (
    order_id VARCHAR(20),
    order_date DATE NULL,
    product_id VARCHAR(10),
    store_id VARCHAR(10),
    customer_id VARCHAR(10),
    quantity INT NULL,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    revenue DECIMAL(10,2),
    cost DECIMAL(10,2),
    profit DECIMAL(10,2)
);

SET SESSION net_read_timeout = 28800;
SET SESSION net_write_timeout = 28800;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(order_id, @order_date, product_id, store_id, customer_id,
 @quantity, @unit_price, @discount, @revenue, @cost, @profit)
SET order_date = CASE WHEN @order_date = '' THEN NULL 
                 ELSE STR_TO_DATE(@order_date, '%d-%m-%Y') END,
    quantity   = NULLIF(@quantity, ''),
    unit_price = NULLIF(REPLACE(@unit_price, ',', ''), ''),
    discount   = NULLIF(REPLACE(@discount, ',', ''), ''),
    revenue    = NULLIF(REPLACE(@revenue, ',', ''), ''),
    cost       = NULLIF(REPLACE(@cost, ',', ''), ''),
    profit     = NULLIF(REPLACE(@profit, ',', ''), '');


SET SESSION net_read_timeout = 28800;
SET SESSION net_write_timeout = 28800;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(order_id, @order_date, product_id, store_id, customer_id,
 @quantity, @unit_price, @discount, @revenue, @cost, @profit)
SET order_date = CASE WHEN @order_date = '' THEN NULL 
                 ELSE STR_TO_DATE(@order_date, '%d-%m-%Y') END,
    quantity   = NULLIF(@quantity, ''),
    unit_price = NULLIF(REPLACE(@unit_price, ',', ''), ''),
    discount   = NULLIF(REPLACE(@discount, ',', ''), ''),
    revenue    = NULLIF(REPLACE(@revenue, ',', ''), ''),
    cost       = NULLIF(REPLACE(@cost, ',', ''), ''),
    profit     = NULLIF(REPLACE(@profit, ',', ''), '');






SELECT COUNT(*) FROM sales;


USE chocolate_sales;



