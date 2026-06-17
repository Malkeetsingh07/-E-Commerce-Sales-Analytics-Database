# 📊 Basic SQL Queries Analysis

#This section contains fundamental SQL queries used to explore and understand the Classic Models database. These queries provide essential business information related to customers, products, orders, and sales performance.


-- 1. All Customers

SELECT *
FROM customers;


-- 2. Customer Names and Countries

SELECT
customerName,
country
FROM customers;


-- 3. Products with Price

SELECT
productName,
buyPrice
FROM products;


-- 4. Customers from USA

SELECT *
FROM customers
WHERE country = 'USA';


-- 5. Products with Stock Greater Than 5000

SELECT
productName,
quantityInStock
FROM products
WHERE quantityInStock > 5000;


-- 6. Total Number of Customers

SELECT COUNT(*) AS total_customers
FROM customers;


-- 7. Total Number of Orders

SELECT COUNT(*) AS total_orders
FROM orders;


-- 8. Top 10 Most Expensive Products

SELECT
productName,
buyPrice
FROM products
ORDER BY buyPrice DESC
LIMIT 10;


-- 9. Orders with Customer Names

SELECT
o.orderNumber,
c.customerName
FROM orders o
JOIN customers c
ON o.customerNumber = c.customerNumber;


-- 10. Total Sales by Product

SELECT
p.productName,
SUM(od.quantityOrdered) AS total_sales
FROM orderdetails od
JOIN products p
ON od.productCode = p.productCode
GROUP BY p.productName
ORDER BY total_sales DESC;