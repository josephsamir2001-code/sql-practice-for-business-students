-- Solutions for exercises.md
-- Tested with SQLite 3. Most queries also work in PostgreSQL and MySQL.

-- ===== Level 1 =====

-- 1. Customers from Germany
SELECT * FROM customers
WHERE country = 'Germany';

-- 2. Products over 40 EUR, most expensive first
SELECT product_name, unit_price FROM products
WHERE unit_price > 40
ORDER BY unit_price DESC;

-- 3. B2B customers
SELECT company_name, city FROM customers
WHERE segment = 'B2B';

-- 4. Cancelled orders
SELECT * FROM orders
WHERE status = 'cancelled';

-- ===== Level 2 =====

-- 5. Customers per country
SELECT country, COUNT(*) AS customers
FROM customers
GROUP BY country
ORDER BY customers DESC;

-- 6. Average price per category
SELECT category, ROUND(AVG(unit_price), 2) AS avg_price
FROM products
GROUP BY category;

-- 7. Orders per status
SELECT status, COUNT(*) AS orders
FROM orders
GROUP BY status;

-- 8. Profit margin per product
SELECT product_name,
       ROUND((unit_price - unit_cost) / unit_price * 100, 1) AS margin_pct
FROM products
ORDER BY margin_pct DESC;

-- ===== Level 3 =====

-- 9. Orders with customer name
SELECT o.order_id, c.company_name, o.order_date
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- 10. Revenue per order (no cancelled orders)
SELECT o.order_id,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY o.order_id
ORDER BY revenue DESC;

-- 11. Revenue per customer
SELECT c.company_name,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY c.company_name
ORDER BY revenue DESC;

-- 12. Revenue per category
SELECT p.category,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM order_items oi
JOIN orders o   ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY p.category
ORDER BY revenue DESC;

-- ===== Level 4 =====

-- 13. Total profit
SELECT ROUND(SUM(oi.quantity * (p.unit_price - p.unit_cost)), 2) AS total_profit
FROM order_items oi
JOIN orders o   ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled';

-- 14. Customers without orders
SELECT c.company_name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 15. Revenue per month in 2026 (SQLite: strftime, PostgreSQL: TO_CHAR(order_date, 'YYYY-MM'))
SELECT strftime('%Y-%m', o.order_date) AS month,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled'
  AND o.order_date BETWEEN '2026-01-01' AND '2026-12-31'
GROUP BY month
ORDER BY month;

-- 16. B2B vs. B2C
SELECT c.segment,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY c.segment;

-- ===== Level 5 =====

-- 17. Products above average price
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- 18. Rank customers by revenue
SELECT company_name, revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM (
    SELECT c.company_name,
           ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
    FROM customers c
    JOIN orders o       ON o.customer_id = c.customer_id
    JOIN order_items oi ON oi.order_id = o.order_id
    JOIN products p     ON p.product_id = oi.product_id
    WHERE o.status <> 'cancelled'
    GROUP BY c.company_name
) t;

-- 19. Revenue share per category
SELECT category, revenue,
       ROUND(revenue * 100.0 / SUM(revenue) OVER (), 1) AS share_pct
FROM (
    SELECT p.category,
           SUM(oi.quantity * p.unit_price) AS revenue
    FROM order_items oi
    JOIN orders o   ON o.order_id = oi.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.status <> 'cancelled'
    GROUP BY p.category
) t
ORDER BY share_pct DESC;

-- 20. Repeat customers and days between first and last order (SQLite)
SELECT c.company_name,
       COUNT(o.order_id) AS orders,
       CAST(julianday(MAX(o.order_date)) - julianday(MIN(o.order_date)) AS INTEGER) AS days_between
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.company_name
HAVING COUNT(o.order_id) > 1
ORDER BY orders DESC;
