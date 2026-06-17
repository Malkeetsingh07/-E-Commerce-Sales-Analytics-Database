# 📊 Business Insights Analysis

#This section focuses on key business metrics and performance indicators derived from the Classic Models database. The analysis helps identify sales trends, customer behavior, inventory status, and overall business performance.

## 🔍 Key Insights Covered


-- 1. Top Selling Products

SELECT
p.productName,
SUM(od.quantityOrdered) AS total_sales
FROM orderdetails od
JOIN products p
ON od.productCode = p.productCode
GROUP BY p.productName
ORDER BY total_sales DESC
LIMIT 10;


-- 2. Monthly Revenue

SELECT
YEAR(o.orderDate) AS year,
MONTH(o.orderDate) AS month,
SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM orders o
JOIN orderdetails od
ON o.orderNumber = od.orderNumber
GROUP BY YEAR(o.orderDate), MONTH(o.orderDate)
ORDER BY year, month;


-- 3. Customer Retention
-- Customers who placed more than one order

SELECT
customerNumber,
COUNT(orderNumber) AS total_orders
FROM orders
GROUP BY customerNumber
HAVING COUNT(orderNumber) > 1;


-- 4. Repeat Customers

SELECT
c.customerName,
COUNT(o.orderNumber) AS repeat_orders
FROM customers c
JOIN orders o
ON c.customerNumber = o.customerNumber
GROUP BY c.customerName
HAVING COUNT(o.orderNumber) > 1
ORDER BY repeat_orders DESC;


-- 5. Region-Wise Sales (Country Wise Sales)

SELECT
c.country,
SUM(od.quantityOrdered * od.priceEach) AS total_sales
FROM customers c
JOIN orders o
ON c.customerNumber = o.customerNumber
JOIN orderdetails od
ON o.orderNumber = od.orderNumber
GROUP BY c.country
ORDER BY total_sales DESC;


-- 6. Inventory Alerts (Low Stock Products)

SELECT
productName,
quantityInStock
FROM products
WHERE quantityInStock < 1000
ORDER BY quantityInStock ASC;


-- 7. Top Customers by Revenue

SELECT
c.customerName,
SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM customers c
JOIN orders o
ON c.customerNumber = o.customerNumber
JOIN orderdetails od
ON o.orderNumber = od.orderNumber
GROUP BY c.customerName
ORDER BY revenue DESC
LIMIT 10;


-- 8. Product Line Performance

SELECT
p.productLine,
SUM(od.quantityOrdered * od.priceEach) AS revenue
FROM products p
JOIN orderdetails od
ON p.productCode = od.productCode
GROUP BY p.productLine
ORDER BY revenue DESC;