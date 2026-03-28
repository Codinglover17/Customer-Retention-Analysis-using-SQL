-- ============================================
-- Project: Customer Retention Analysis using SQL
-- Tool: SQL Server (SSMS)
-- Description: Analyze repeat customers and retention rate
-- ============================================

-- Step 1: First Purchase Date per Customer

WITH first_purchase AS (
    SELECT 
        customerid,
        MIN(orderdate) AS first_order_date
    FROM sales.orders
    GROUP BY customerid
)

SELECT 
    c.customerid,
    c.firstname,
    c.lastname,
    fp.first_order_date
FROM sales.customers c
LEFT JOIN first_purchase fp
    ON c.customerid = fp.customerid;


-- Step 2: Repeat Customers

SELECT 
    customerid,
    COUNT(orderid) AS total_orders
FROM sales.orders
GROUP BY customerid
HAVING COUNT(orderid) > 1
ORDER BY total_orders DESC;


-- Step 3: Retention Classification

WITH customer_orders AS (
    SELECT 
        customerid,
        COUNT(orderid) AS total_orders
    FROM sales.orders
    GROUP BY customerid
)

SELECT 
    customerid,
    total_orders,
    CASE 
        WHEN total_orders > 1 THEN 'Retained'
        ELSE 'One-Time Customer'
    END AS retention_status
FROM customer_orders;


-- Step 4: Retention Rate Calculation

WITH customer_orders AS (
    SELECT 
        customerid,
        COUNT(orderid) AS total_orders
    FROM sales.orders
    GROUP BY customerid
)

SELECT 
    COUNT(CASE WHEN total_orders > 1 THEN 1 END) * 100.0 /
    COUNT(*) AS retention_rate
FROM customer_orders;
