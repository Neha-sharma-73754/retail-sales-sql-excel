-- 1. Total revenue by category
SELECT category,
       SUM(quantity) AS total_qty,
       SUM(quantity * unit_price) AS total_revenue
FROM sales_data
GROUP BY category
ORDER BY total_revenue DESC;

-- 2. Revenue by region
SELECT region,
       SUM(quantity * unit_price) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;

-- 3. New vs Repeat customer revenue
SELECT customer_type,
       COUNT(*) AS orders_count,
       SUM(quantity * unit_price) AS total_revenue
FROM sales_data
GROUP BY customer_type;
