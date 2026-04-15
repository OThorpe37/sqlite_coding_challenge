-- I used SQLTools and SQLTools SQLite Driver to run this code. --
-- I validated results by comparing them with the original database where appropriate, checking that joins produced the expected relationships, and confirming that row counts ported correctly (i.e. the top 5 returned only 5 rows) --

-- Task 1 - Top 5 Customers by Total Spend --
-- ======================================= --
SELECT
    c.first_name || ' ' || c.last_name AS customer_full_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spend
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;

-- Task 2 - Total Revenue by Category --
-- ================================== --
SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Task 3 - Employees Earning Above Their Department Average --
-- ========================================================= --
SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    ROUND(AVG(e2.salary), 2) AS department_average
FROM employees e
JOIN departments d ON e.department_id = d.id
JOIN employees e2 ON e.department_id = e2.department_id
GROUP BY e.id, e.first_name, e.last_name, d.name, e.salary
HAVING e.salary > AVG(e2.salary)
ORDER BY d.name, e.salary DESC;

-- Task 4 - Cities with the Most Loyal Customers --
-- ============================================= --
SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city ASC;

-- Task 4 Extension- Loyalty Distribution --
-- ====================================== --
SELECT
    city,
    SUM (CASE WHEN loyalty_level = 'Gold' THEN 1 ELSE 0 END) AS gold_count,
    SUM (CASE WHEN loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver_count,
    SUM (CASE WHEN loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze_count
FROM customers
GROUP BY city
ORDER BY gold_count DESC, city ASC;