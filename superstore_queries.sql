-- Superstore sales analysis in SQL (MariaDB)
-- Table: superstore.orders

-- 1. How many rows were loaded, and what are total sales and profit?
SELECT COUNT(*) AS total_rows, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM superstore.orders;

-- 2. Sales, profit and profit margin by region
SELECT region, SUM(sales) AS total_sales, SUM(profit) AS total_profit,
       SUM(profit) / SUM(sales) * 100 AS profit_margin
FROM superstore.orders
GROUP BY region
ORDER BY profit_margin DESC;

-- 3. Which sub-categories lose money?
SELECT sub_category, SUM(profit) AS total_profit
FROM superstore.orders
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- 4. How does discount affect profit in Tables?
SELECT discount, SUM(profit) AS total_profit, AVG(profit) AS avg_profit,
       COUNT(*) AS lines_count
FROM superstore.orders
WHERE sub_category = 'Tables'
GROUP BY discount
ORDER BY discount ASC;
