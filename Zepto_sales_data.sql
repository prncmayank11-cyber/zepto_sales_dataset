
CREATE TABLE Zepto_v1 (
sku_id SERIAL PRIMARY KEY,
Category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INT,
discountedSellingPrice NUMERIC(8,2),
weightInGms INT,
outOfStock BOOL,
quantity INT
);

SELECT * FROM Zepto_v1

SELECT COUNT(*) FROM Zepto_v1

--Checking Null Values
SELECT * FROM Zepto_v1
WHERE category is null
OR
name is null
OR
mrp is null
OR
discountPercent is null
OR
availableQuantity is null
OR
discountedsellingprice is null
OR
weightingms is null
OR
outofstock is null
OR
quantity is null;

--Different Product Categories
SELECT DISTINCT category
FROM Zepto_v1

--product in stock and out of stock
SELECT outofstock, COUNT(sku_id)
FROM Zepto_v1
GROUP BY outofstock

--Product With Price = 0
SELECT * FROM Zepto_v1
WHERE mrp = 0 AND discountpercent = 0;

DELETE FROM Zepto_v1
WHERE mrp = 0;

--Find the top 10 best-value products based on the discount percentage
SELECT DISTINCT name, mrp, discountpercent
FROM Zepto_v1
ORDER BY discountpercent desc
LIMIT 10;

--Calculate estimated revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) as Total_revenue
FROM Zepto_v1
GROUP BY category
ORDER BY Total_revenue

--Find all the products where MRP is greater than 50000 And discount is less than 10%
SELECT DISTINCT name, mrp, discountpercent
FROM Zepto_v1
WHERE mrp > 50000 and discountpercent < 10
ORDER BY mrp, discountpercent;

--Identify the top 5 categories offering the highest average discount percent
SELECT category, avg(discountpercent) as Average_D_P
FROM Zepto_v1
GROUP BY Category
ORDER BY Average_D_P DESC
LIMIT 5;

--What is the total inventory weight per category
SELECT DISTINCT category, SUM(weightingms * availablequantity) AS Total_weight
FROM Zepto_v1
Group by category
ORDER BY Total_weight