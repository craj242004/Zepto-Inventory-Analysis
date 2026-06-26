drop table if exists zepto;

--Created a structured table with appropriate data types

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150)NOT NULL,
mrp NUMERIC(8,2),
discountpercent NUMERIC(5,2),
availablequantity INTEGER,
discountedsellingprice NUMERIC(8,2),
weightINgrams INTEGER,
outofstock BOOLEAN,
quantity INTEGER
);
 
--count of rows
select count(*) from zepto;
--sample data 
SELECT * from zepto
LIMIT 10;

--Checked for missing (NULL) values
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR 
discountpercent IS NULL
OR 
discountedSellingprice IS NULL
OR
weightingrams IS NULL
OR
availablequnatity IS NULL
OR
outofstock IS NULL
OR 
quantity IS NULL;

--differnt product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--products in stock vs out of stock
SELECT outofstock, COUNT(sku_id)
FROM zepto
GROUP BY outofstock;

--Identified duplicate products
SELECT name,COUNT(sku_id) as "Number of SKU's"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY count(sku_id) DESC;

--data cleaning  

--Found invalid records (MRP = 0)
SELECT * FROM zepto
WHERE mrp=0 OR discountedsellingprice=0;

--Removed invalid records
DELETE from zepto
WHERE MRP = 0;

--Standardized price units by converting paise to rupees
UPDATE zepto
SET mrp =MRP/100.0,
discountedsellingprice=discountedsellingprice/100.0;

SELECT mrp,discountedsellingprice from zepto;

--Business Insights

--Q1 Find the top 10 best value products based on the discount percentage
SELECT DISTINCT name,mrp,discountpercent
FROM zepto
ORDER BY discountpercent desc
LIMIT 10;

--Q2 what are the products with HIGH MRP but out of stock 
SELECT DISTINCT name,mrp
FROM zepto
WHERE outofstock =True and mrp > 300
ORDER BY mrp desc;

--Q3.calculate estimated revenue for each category 
SELECT category,
SUM(discountedsellingprice * availablequnatity)AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue desc;

--Q4.Find the all products where MRP is greater than 500 and discount is less tahn 10%
SELECT DISTINCT name,mrp,discountpercent
FROM zepto 
WHERE mrp > 500 AND discountpercent < 10
ORDER BY mrp DESC;

--Q5.Identify the top 5 categories offering the highest average discount percentage 
SELECT category,
ROUND(AVG(discountpercent)) as disc
from zepto
GROUP BY category 
ORDER BY disc DESC
LIMIT 5;

--Q6.find the price per gram for products above 100g and sort by best value
SELECT DISTINCT name ,weightingrams,discountedsellingprice,
ROUND(discountedsellingprice/weightingrams,2) AS price_per_gram
FROM zepto
WHERE weightingrams>= 100
ORDER BY price_per_gram;

--Q7.group the products into categories like low,medium,bulk
SELECT DISTINCT name,weightingrams,
CASE 
WHEN weightingrams < 1000 THEN 'low'
WHEN weightingrams < 5000 THEN 'medium'
ELSE 'bulk'
END AS weight_category
FROM zepto
ORDER BY weight_category desc;

--Q8.what is the total inventory weight per category
SELECT
category,
ROUND(SUM(weightingrams)/1000.0,2) AS weight_in_kg
FROM zepto
GROUP BY category
ORDER BY weight_in_kg DESC;









