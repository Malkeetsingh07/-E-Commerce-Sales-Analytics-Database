# ⚙️ Stored Procedures

## Overview

Stored Procedures are saved SQL programs used to automate frequently used business queries and reduce repetitive coding.

## Why We Used Stored Procedures

- Improve query reusability
- Automate business reports
- Reduce manual SQL writing
- Improve database efficiency

## Stored Procedures Implemente


-- ===========================================
-- PROCEDURE 1: Customer Order History
-- ===========================================

DELIMITER //

CREATE PROCEDURE GetCustomerOrders
(IN cust_id INT)

BEGIN

    SELECT *
    FROM orders
    WHERE customerNumber = cust_id;

END //

DELIMITER ;

-- Run Procedure

CALL GetCustomerOrders(103);



-- ===========================================
-- PROCEDURE 2: Low Inventory Alert
-- ===========================================

DELIMITER //

CREATE PROCEDURE GetLowInventoryProducts()

BEGIN

    SELECT
        productName,
        quantityInStock

    FROM products

    WHERE quantityInStock < 1000

    ORDER BY quantityInStock ASC;

END //

DELIMITER ;

-- Run Procedure

CALL GetLowInventoryProducts();


-- ===========================================
-- PROCEDURE 2: Top Customer Revenue
-- ===========================================

DELIMITER //

CREATE PROCEDURE GetCustomerRevenue
(IN cust_id INT)

BEGIN

    SELECT
        c.customerName,
        SUM(od.quantityOrdered * od.priceEach) AS total_revenue

    FROM customers c
    JOIN orders o
        ON c.customerNumber = o.customerNumber
    JOIN orderdetails od
        ON o.orderNumber = od.orderNumber

    WHERE c.customerNumber = cust_id

    GROUP BY c.customerName;

END //

DELIMITER ;

-- Run Procedure

CALL GetCustomerRevenue(103);