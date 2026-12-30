-- Total revenue by region
SELECT region, SUM(quantity * unit_price) AS revenue
FROM sales GROUP BY region ORDER BY revenue DESC;
-- Monthly revenue
SELECT SUBSTR(order_date,1,7) AS month, SUM(quantity * unit_price) AS revenue
FROM sales GROUP BY month ORDER BY month;
-- Top products
SELECT product, SUM(quantity) AS units, SUM(quantity * unit_price) AS revenue
FROM sales GROUP BY product ORDER BY revenue DESC;
-- Month over month revenue growth
WITH monthly AS (
 SELECT SUBSTR(order_date,1,7) AS month, SUM(quantity*unit_price) AS revenue
 FROM sales GROUP BY month
), comparison AS (
 SELECT month,revenue,LAG(revenue) OVER(ORDER BY month) AS previous_revenue FROM monthly
)
SELECT month,revenue,ROUND(100.0*(revenue-previous_revenue)/NULLIF(previous_revenue,0),2) AS growth_pct FROM comparison;
