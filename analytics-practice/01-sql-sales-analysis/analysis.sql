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

-- AI-assisted practice extension: top-selling product(s) within each region by revenue
-- DENSE_RANK keeps ties (East has two equally ranked products)
WITH product_revenue AS (
    SELECT region, product, SUM(quantity * unit_price) AS revenue
    FROM sales
    GROUP BY region, product
), ranked AS (
    SELECT region, product, revenue,
           SUM(revenue) OVER (PARTITION BY region) AS region_revenue,
           DENSE_RANK() OVER (PARTITION BY region ORDER BY revenue DESC) AS revenue_rank
    FROM product_revenue
)
SELECT region, product, revenue,
       ROUND(100.0 * revenue / NULLIF(region_revenue, 0), 2) AS region_share_pct
FROM ranked
WHERE revenue_rank = 1
ORDER BY region, product;
