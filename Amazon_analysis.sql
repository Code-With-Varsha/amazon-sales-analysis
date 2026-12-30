USE amazon_db;

-- View sample data
SELECT * FROM amazon_sales LIMIT 10;

-- Total orders
SELECT COUNT(*) AS total_orders
FROM amazon_sales;

-- Total sales
SELECT SUM(Amount) AS total_sales
FROM amazon_sales;

-- Sales by category
SELECT Category, SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY Category
ORDER BY total_sales DESC;

-- Top 10 states by sales
SELECT `ship-state`, SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY `ship-state`
ORDER BY total_sales DESC
LIMIT 10;

-- Orders by status
SELECT Status, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Status;

-- Monthly sales
SELECT MONTHNAME(Date) AS month_name, SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY month_name;

-- Orders by size
SELECT Size, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Size
ORDER BY total_orders DESC;

-- Orders by fulfilment type
SELECT Fulfilment, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Fulfilment;

-- B2B vs B2C orders
SELECT B2B, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY B2B;

-- B2B vs B2C sales
SELECT B2B, SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY B2B;

-- Top 10 cities by orders
SELECT `ship-city`, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `ship-city`
ORDER BY total_orders DESC
LIMIT 10;

-- Orders by category
SELECT Category, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Category
ORDER BY total_orders DESC;

-- Average order value
SELECT AVG(Amount) AS average_order_value
FROM amazon_sales;

-- Orders by courier status
SELECT `Courier Status`, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `Courier Status`;

-- Orders by ship service level
SELECT `ship-service-level`, COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `ship-service-level`;

-- Average amount by category
SELECT Category, AVG(Amount) AS avg_amount
FROM amazon_sales
GROUP BY Category
ORDER BY avg_amount DESC;