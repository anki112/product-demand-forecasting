CREATE TABLE IF NOT EXISTS sales_orders (
    order_id VARCHAR PRIMARY KEY,
    order_date DATE,
    product_id VARCHAR,
    product_name VARCHAR,
    category VARCHAR,
    quantity_sold INT,
    unit_price NUMERIC,
    revenue NUMERIC
);

SELECT COUNT(*) FROM sales_orders;
SELECT * FROM sales_orders LIMIT 10;

---Monthly demand trend

SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(quantity_sold) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM sales_orders
GROUP BY month
ORDER BY month;


----Top products by demand

SELECT
    product_name,
    SUM(quantity_sold) AS total_quantity
FROM sales_orders
GROUP BY product_name
ORDER BY total_quantity DESC;


----Top products by revenue

SELECT
    product_name,
    SUM(revenue) AS total_revenue
FROM sales_orders
GROUP BY product_name
ORDER BY total_revenue DESC;




----Category-wise revenue contribution

SELECT
    category,
    SUM(revenue) AS total_revenue,
    ROUND(
        100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (),
        2
    ) AS revenue_percentage
FROM sales_orders
GROUP BY category
ORDER BY total_revenue DESC;


----Pareto Analysis(80/20 rule)


WITH product_revenue AS (
    SELECT
        product_name,
        SUM(revenue) AS revenue
    FROM sales_orders
    GROUP BY product_name
),
ranked AS (
    SELECT
        product_name,
        revenue,
        SUM(revenue) OVER (ORDER BY revenue DESC) AS running_total,
        SUM(revenue) OVER () AS total_revenue
    FROM product_revenue
)
SELECT
    product_name,
    revenue,
    ROUND(100.0 * running_total / total_revenue, 2) AS cumulative_percentage
FROM ranked
ORDER BY revenue DESC;




