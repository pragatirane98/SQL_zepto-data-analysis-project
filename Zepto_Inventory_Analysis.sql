DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(150),
name VARCHAR (150) NOT NULL,
mrp NUMERIC(10,2),
discountpercentage NUMERIC(5,2),
availablequantity INTEGER,
discountedsellingprice NUMERIC(8,2),
weightingms INTEGER,
outofstock BOOLEAN,
quantity INTEGER
);

-- data exploration

-- count of rows
SELECT COUNT(*) FROM zepto

-- sample data
SELECT * FROM zepto

-- null values
SELECT * FROM zepto
WHERE name IS NULL
OR mrp IS NULL
OR discountpercentage IS NULL
OR availablequantity IS NULL
OR discountedsellingprice IS NULL
OR weightingms IS NULL
OR outofstock IS NULL
OR quantity IS NULL
OR category IS NULL;

-- distinct product categories
SELECT DISTINCT category FROM zepto

--product in stock vs. out of stock
SELECT outofstock, COUNT(sku_id) FROM zepto
GROUP BY outofstock;

--product names present multiple times
SELECT name, COUNT(sku_id)
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC

-- data cleaning

-- product price is zero
SELECT * FROM zepto
WHERE mrp = 0;

-- deleting row where product price is zero

DELETE FROM zepto
WHERE mrp = 0;

-- converting paise to rupee
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

-- BUSINESS INSIGHTS
-- top 10 best value product based on discount percentage
SELECT DISTINCT name,category,discountpercentage
FROM zepto
ORDER BY discountpercentage DESC
LIMIT 10;

-- high mrp products which are currently out of stock
SELECT DISTINCT name,category,mrp,outofstock FROM zepto
WHERE outofstock = 'true'
ORDER BY mrp DESC;

--estimated potential revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESC;

--filtering expensive product with MRP >500 and minimum discount
SELECT category,name,mrp,discountpercentage FROM zepto
WHERE mrp>500
ORDER BY discountpercentage ASC, mrp DESC;

--top 5 categories offering highest average discount
SELECT category,ROUND(AVG(discountpercentage),2)
FROM zepto
GROUP BY category
ORDER BY AVG(discountpercentage) DESC
LIMIT 5;

--Calculated price per gram for products above 100g to identify value-for-money products
SELECT name,category,ROUND((weightingms/discountedsellingprice),2) AS price_per_gram
FROM zepto
WHERE weightingms >=100
ORDER BY price_per_gram DESC;

--group products into categories like Low, Medium,Bulk.
SELECT name,category,weightingms,
CASE WHEN weightingms < 1000 THEN 'low'
WHEN weightingms <5000 THEN 'Medium'
ELSE 'Bulk'
END AS weight_category
 FROM zepto;
 
-- What is total inventory weight per categpory?
SELECT category,SUM(weightingms* availablequantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;

--How many products are available in each category?
SELECT category,COUNT(name) AS number_of_products
FROM zepto
GROUP BY category
ORDER BY number_of_products DESC;

--List all products that are currently out of stock.
SELECT name,category,outofstock 
FROM zepto
WHERE outofstock = 'true';

--Find the average MRP per category.
SELECT category,ROUND(AVG(mrp),2) AS average_mrp
FROM zepto
GROUP BY category;

--Find the top 10 most expensive products based on MRP.
SELECT DISTINCT name,category,mrp FROM zepto
ORDER BY mrp DESC
LIMIT 10;

--How many products have a discount greater than 20%?
SELECT name,category,discountpercentage 
FROM zepto
WHERE discountpercentage >20
ORDER BY discountpercentage DESC;

-- PRICING AND DISCOUNT ANALYSIS
-- Find the average discount percentage per category.
SELECT category, ROUND(AVG(discountpercentage),2) AS average_discount_percentage
FROM zepto
GROUP BY category

--Calculate the price difference between MRP and discounted selling price for each product.
SELECT name, category, (mrp-discountedsellingprice) AS price_difference
FROM zepto
ORDER BY price_difference DESC;

--Which product has the highest absolute discount value (MRP − discounted price)?
SELECT name, category, (mrp-discountedsellingprice) AS price_difference
FROM zepto
ORDER BY price_difference DESC
LIMIT 1;

--Find categories where the average discount percent is below 10%.
SELECT category, ROUND(AVG(discountpercentage),2) AS average_discount_percentage
FROM zepto
WHERE discountpercentage <= 10
GROUP BY category;
