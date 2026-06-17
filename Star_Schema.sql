
/*========================================
        STAR SCHEMA CREATION
========================================*/


/*========================================
            FACT TABLE
========================================*/

/*
fact_sales table stores transactional sales data.
Used for analytics and reporting.
*/

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY AUTO_INCREMENT,
    orderNumber INT,
    customerNumber INT,
    productCode VARCHAR(15),
    employeeNumber INT,
    orderDate DATE,
    quantityOrdered INT,
    priceEach DECIMAL(10,2),
    total_sales DECIMAL(10,2)
);



/*========================================
        DIMENSION TABLES
========================================*/


/*
dim_customers table stores customer information.
*/

CREATE TABLE dim_customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    creditLimit DECIMAL(10,2)
);



/*
dim_products table stores product information.
*/

CREATE TABLE dim_products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(70),
    productLine VARCHAR(50),
    productVendor VARCHAR(50),
    buyPrice DECIMAL(10,2),
    MSRP DECIMAL(10,2)
);



/*
dim_date table stores date related information.
*/

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATE,
    month_name VARCHAR(20),
    quarter_no VARCHAR(10),
    year_no INT
);



/*
dim_employees table stores employee information.
*/

CREATE TABLE dim_employees (
    employeeNumber INT PRIMARY KEY,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    jobTitle VARCHAR(50),
    officeCode VARCHAR(10)
);



/*
dim_offices table stores office location information.
*/

CREATE TABLE dim_offices (
    officeCode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    territory VARCHAR(10)
);



/*========================================
        INSERT DATA INTO FACT TABLE
========================================*/

/*
This query combines data from:
- orders
- customers
- orderdetails

and inserts analytical data into fact_sales table.
*/

INSERT INTO fact_sales (
    orderNumber,
    customerNumber,
    productCode,
    employeeNumber,
    orderDate,
    quantityOrdered,
    priceEach,
    total_sales
)

SELECT
    o.orderNumber,
    c.customerNumber,
    od.productCode,
    c.salesRepEmployeeNumber,
    o.orderDate,
    od.quantityOrdered,
    od.priceEach,
    (od.quantityOrdered * od.priceEach)

FROM orders o
JOIN customers c
ON o.customerNumber = c.customerNumber

JOIN orderdetails od
ON o.orderNumber = od.orderNumber;



/*========================================
            STAR SCHEMA SUMMARY
========================================*/

/*
Star Schema is a data warehouse model used for:
- Reporting
- Analytics
- Business Intelligence

It contains:
- One Fact Table
- Multiple Dimension Tables

Fact table stores transactional data.
Dimension tables store descriptive business data.

Benefits:
- Faster reporting
- Easy analytics
- Better dashboard performance
- Simple query structure
*/


