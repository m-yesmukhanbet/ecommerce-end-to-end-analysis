-- Project: E-commerce End-to-End Analysis
-- File: 02_export_business_tables.sql
-- Goal: Create business summary tables for Python and Tableau.

-- 01. Monthly revenue table

CREATE TABLE monthly_revenue AS
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp::timestamp)::date AS order_month,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price)::numeric, 2) AS product_revenue,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value)::numeric, 2) AS total_revenue,
    ROUND((SUM(oi.price + oi.freight_value) / COUNT(DISTINCT oi.order_id))::numeric, 2) AS average_order_value
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
GROUP BY order_month
ORDER BY order_month;


-- 02. Revenue by product category

CREATE TABLE category_revenue AS
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name) AS product_category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price)::numeric, 2) AS product_revenue,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value)::numeric, 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY total_revenue DESC;


-- 03. Revenue by customer state

CREATE TABLE state_revenue AS
SELECT
    c.customer_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    ROUND(SUM(oi.price + oi.freight_value)::numeric, 2) AS total_revenue,
    ROUND((SUM(oi.price + oi.freight_value) / COUNT(DISTINCT oi.order_id))::numeric, 2) AS average_order_value
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;


-- 04. Delivery performance by customer state

CREATE TABLE delivery_performance AS
SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date::timestamp > o.order_estimated_delivery_date::timestamp
    ) AS late_orders,
    ROUND(
        (
            COUNT(*) FILTER (
                WHERE o.order_delivered_customer_date::timestamp > o.order_estimated_delivery_date::timestamp
            )::numeric / COUNT(*) * 100
        ),
        2
    ) AS late_delivery_percentage,
    ROUND(
        AVG(
            EXTRACT(
                DAY FROM (
                    o.order_delivered_customer_date::timestamp - o.order_purchase_timestamp::timestamp
                )
            )
        )::numeric,
        2
    ) AS avg_delivery_days
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
  AND o.order_delivered_customer_date <> ''
GROUP BY c.customer_state
ORDER BY late_delivery_percentage DESC;


-- 05. Seller performance

CREATE TABLE seller_performance AS
SELECT
    oi.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price + oi.freight_value)::numeric, 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY oi.seller_id, s.seller_city, s.seller_state
ORDER BY total_revenue DESC;