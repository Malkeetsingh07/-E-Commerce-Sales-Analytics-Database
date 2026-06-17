# 📊 SQL Views

## Purpose of Creating Views

Views were created to simplify complex analytical queries and improve reporting efficiency. Instead of writing lengthy JOIN, GROUP BY, and aggregation queries repeatedly, views provide a reusable reporting layer that can be accessed with a simple SELECT statement.

### Benefits of Using Views

- Simplifies complex SQL queries.
- Improves query reusability.
- Reduces code duplication.
- Makes reporting faster and more efficient.
- Provides a clean layer between raw tables and business reports.
- Enhances database maintainability.

## Views Created-- ===========================================
-- 1. Top Selling Products View
-- ===========================================

CREATE VIEW vw_top_selling_products AS
SELECT
    p.productName,
    SUM(od.quantityOrdered) AS total_sales
FROM orderdetails od
JOIN products p
    ON od.productCode = p.productCode
GROUP BY p.productName;

SELECT *
FROM vw_top_selling_products
ORDER BY total_sales DESC
LIMIT 10;


-- ===========================================
-- 2. Monthly Revenue View
-- ===========================================

CREATE VIEW vw_monthly_revenue AS
SELECT
    YEAR(o.orderDate) AS year,
    MONTH(o.orderDate) AS month,
    SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM orders o
JOIN orderdetails od
    ON o.orderNumber = od.orderNumber
GROUP BY YEAR(o.orderDate), MONTH(o.orderDate);

SELECT *
FROM vw_monthly_revenue
ORDER BY year, month;


-- ===========================================
-- 3. Customer Retention View
-- ===========================================

CREATE VIEW vw_customer_retention AS
SELECT
    customerNumber,
    COUNT(orderNumber) AS total_orders
FROM orders
GROUP BY customerNumber
HAVING COUNT(orderNumber) > 1;

SELECT *
FROM vw_customer_retention
ORDER BY total_orders DESC;


-- ===========================================
-- 4. Repeat Customers View
-- ===========================================

CREATE VIEW vw_repeat_customers AS
SELECT
    c.customerName,
    COUNT(o.orderNumber) AS repeat_orders
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
GROUP BY c.customerName
HAVING COUNT(o.orderNumber) > 1;

SELECT *
FROM vw_repeat_customers
ORDER BY repeat_orders DESC;


-- ===========================================
-- 5. Region Wise Sales View
-- ===========================================

CREATE VIEW vw_region_sales AS
SELECT
    c.country,
    SUM(od.quantityOrdered * od.priceEach) AS total_sales
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
JOIN orderdetails od
    ON o.orderNumber = od.orderNumber
GROUP BY c.country;

SELECT *
FROM vw_region_sales
ORDER BY total_sales DESC;


-- ===========================================
-- 6. Inventory Alerts View
-- ===========================================

CREATE VIEW vw_inventory_alerts AS
SELECT
    productName,
    quantityInStock
FROM products
WHERE quantityInStock < 1000;

SELECT *
FROM vw_inventory_alerts
ORDER BY quantityInStock ASC;


-- ===========================================
-- 7. Top Customers Revenue View
-- ===========================================

CREATE VIEW vw_top_customers_revenue AS
SELECT
    c.customerName,
    SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
JOIN orderdetails od
    ON o.orderNumber = od.orderNumber
GROUP BY c.customerName;

SELECT *
FROM vw_top_customers_revenue
ORDER BY revenue DESC
LIMIT 10;


-- ===========================================
-- 8. Product Line Performance View
-- ===========================================

CREATE VIEW vw_productline_performance AS
SELECT
    p.productLine,
    SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM products p
JOIN orderdetails od
    ON p.productCode = od.productCode
GROUP BY p.productLine;

SELECT *
FROM vw_productline_performance
ORDER BY revenue DESC;

