-- ─────────────────────────────────────────
-- FOOD DELIVERY SALES ANALYSIS
-- Tool: MySQL
-- Author: [Your Name]
-- ─────────────────────────────────────────

DROP DATABASE IF EXISTS sales_data;
CREATE DATABASE sales_data;
USE sales_data;

-- ─────────────────────────────────────────
-- TABLE CREATION
-- ─────────────────────────────────────────

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(50),
    member_type   VARCHAR(50)
);

CREATE TABLE food (
    item_code  INT PRIMARY KEY,
    food_name  VARCHAR(50),
    food_type  VARCHAR(50)
);

CREATE TABLE restaurant (
    restaurant_code INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    restaurant_type VARCHAR(50)
);

CREATE TABLE mon_orders (
    order_id        INT PRIMARY KEY NOT NULL,
    order_date      DATE,
    customer_id     INT,
    restaurant_id   INT,
    food_item       INT,
    quantity        INT,
    deliver_status  VARCHAR(50),
    payment_method  VARCHAR(50),
    FOREIGN KEY (customer_id)   REFERENCES customers (customer_id),
    FOREIGN KEY (food_item)     REFERENCES food (item_code),
    FOREIGN KEY (restaurant_id) REFERENCES restaurant (restaurant_code)
);

-- ─────────────────────────────────────────
-- BASIC DATA EXPLORATION
-- ─────────────────────────────────────────

SELECT * FROM mon_orders;
SELECT * FROM customers;
SELECT * FROM restaurant;
SELECT * FROM food;

-- ─────────────────────────────────────────
-- BUSINESS ANALYSIS QUERIES
-- ─────────────────────────────────────────

-- 1. Total number of orders
-- Answer: 2746
SELECT COUNT(*) AS total_orders
FROM mon_orders;

-- 2. Total quantity sold
-- Answer: 15,138
SELECT SUM(quantity) AS total_quantity
FROM mon_orders;

-- 3. Total quantity sold for successfully delivered orders
SELECT
    order_id,
    deliver_status,
    SUM(quantity) AS total_quantity
FROM mon_orders
WHERE deliver_status = 'Delivered'
GROUP BY order_id, deliver_status;

-- 4. Total number of orders placed by each payment method
SELECT
    payment_method,
    COUNT(order_id) AS total_number_of_orders
FROM mon_orders
GROUP BY payment_method;

-- 5. Total quantity sold for each delivery status
SELECT
    deliver_status,
    SUM(quantity) AS total_quantity
FROM mon_orders
GROUP BY deliver_status;

-- 6. Total number of orders placed by each member type
SELECT
    c.member_type,
    COUNT(m.order_id) AS total_orders
FROM customers c
INNER JOIN mon_orders m ON m.customer_id = c.customer_id
GROUP BY c.member_type;

-- 7. Restaurants that sold total quantity less than 2000
SELECT
    r.restaurant_name,
    SUM(m.quantity) AS total_quantity
FROM restaurant r
INNER JOIN mon_orders m ON m.restaurant_id = r.restaurant_code
GROUP BY r.restaurant_name
HAVING total_quantity < 2000;

-- 8. List of all restaurants with total orders, sorted highest to lowest
SELECT
    r.restaurant_name,
    COUNT(m.order_id) AS total_orders
FROM restaurant r
INNER JOIN mon_orders m ON m.restaurant_id = r.restaurant_code
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;

-- 9. Monthly order trend (increasing or decreasing over time)
SELECT
    MONTH(order_date)  AS monthly_order,
    COUNT(order_id)    AS total_orders
FROM mon_orders
GROUP BY monthly_order
ORDER BY monthly_order;

-- 10. Orders placed by Gold members (multi-table join)
SELECT
    m.order_id,
    c.customer_name,
    f.food_name
FROM mon_orders m
JOIN customers  c ON m.customer_id   = c.customer_id
JOIN food       f ON m.food_item     = f.item_code
JOIN restaurant r ON m.restaurant_id = r.restaurant_code
WHERE c.member_type = 'Gold';

-- ─────────────────────────────────────────
-- ADVANCED ANALYSIS — CTE
-- ─────────────────────────────────────────

-- 11. Food items whose total sales are above their food-type average
WITH sales AS (
    SELECT
        f.food_name,
        f.food_type,
        SUM(o.quantity) AS total_sales
    FROM mon_orders o
    JOIN food f ON o.food_item = f.item_code
    GROUP BY f.food_name, f.food_type
),
avg_sales AS (
    SELECT
        food_type,
        AVG(total_sales) AS avg_sales
    FROM sales
    GROUP BY food_type
)
SELECT
    s.food_name,
    s.food_type,
    s.total_sales,
    a.avg_sales
FROM sales s
JOIN avg_sales a ON s.food_type = a.food_type
WHERE s.total_sales > a.avg_sales;
