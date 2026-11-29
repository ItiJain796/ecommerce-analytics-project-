CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
SHOW DATABASES;

USE ecommerce_analytics;

SHOW TABLES;

SELECT COUNT(*) FROM sales;

SELECT
    ROUND(SUM(price), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(price), 2) AS avg_item_price
FROM sales;

SELECT
    product_category_name,
    ROUND(SUM(price), 2) AS category_sales
FROM sales
GROUP BY product_category_name
ORDER BY category_sales DESC
LIMIT 10;

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(price), 2) AS monthly_sales
FROM sales
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY month;

SELECT
    customer_state,
    ROUND(SUM(price), 2) AS total_sales
FROM sales
GROUP BY customer_state
ORDER BY total_sales DESC;

SHOW COLUMNS FROM sales;

SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(price) AS order_total
    FROM sales
    GROUP BY order_id
) AS order_summary;

USE ecommerce_analytics;

DROP TABLE sales;

SELECT COUNT(*) FROM sales;

SHOW COLUMNS FROM sales;

SELECT
    COUNT(*) AS total_rows,
    SUM(order_status_x IS NULL) AS null_x,
    SUM(order_status_y IS NULL) AS null_y,
    SUM(order_status_x <> order_status_y) AS mismatches
FROM sales;

ALTER TABLE sales
CHANGE COLUMN order_status_x order_status VARCHAR(50);

ALTER TABLE sales
DROP COLUMN order_status_y;

SHOW COLUMNS FROM sales;

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    COUNT(DISTINCT CASE
        WHEN order_status = 'delivered' THEN order_id
    END) AS delivered_orders,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'delivered' THEN order_id
        END) * 100.0 / COUNT(DISTINCT order_id),
        2
    ) AS delivery_rate
FROM sales;

SELECT USER(), CURRENT_USER();

SELECT COUNT(*)
FROM payment_table;

SELECT *
FROM payment_table
LIMIT 5;