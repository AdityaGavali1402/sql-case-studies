-- ============================================================
-- SQL TASK 5 - RETAIL / SUPERMARKET ANALYSIS
-- ============================================================

CREATE DATABASE retail_task;
USE retail_task;

-- ============================================================
-- CREATE TABLE
-- ============================================================

CREATE TABLE retail_sales (
    Sale_ID INT PRIMARY KEY,
    Product VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Discount DECIMAL(5,2),
    Sale_Date DATE,
    Store VARCHAR(50)
);

-- ============================================================
-- INSERT 1000 RECORDS
-- ============================================================

INSERT INTO retail_sales
(Sale_ID, Product, Category, Quantity, Unit_Price,
 Discount, Sale_Date, Store)

WITH RECURSIVE numbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 1000
)

SELECT
    n AS Sale_ID,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 'Rice'
        WHEN 1 THEN 'Wheat Flour'
        WHEN 2 THEN 'Cooking Oil'
        WHEN 3 THEN 'Milk'
        WHEN 4 THEN 'Biscuits'
        WHEN 5 THEN 'Shampoo'
        WHEN 6 THEN 'Soap'
        WHEN 7 THEN 'Toothpaste'
        WHEN 8 THEN 'Soft Drink'
        WHEN 9 THEN 'Coffee'
    END AS Product,

    CASE ((n - 1) % 5)
        WHEN 0 THEN 'Grocery'
        WHEN 1 THEN 'Dairy'
        WHEN 2 THEN 'Personal Care'
        WHEN 3 THEN 'Beverages'
        WHEN 4 THEN 'Food'
    END AS Category,

    ((n * 3) % 10) + 1 AS Quantity,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 1200.00
        WHEN 1 THEN 450.00
        WHEN 2 THEN 180.00
        WHEN 3 THEN 70.00
        WHEN 4 THEN 50.00
        WHEN 5 THEN 250.00
        WHEN 6 THEN 80.00
        WHEN 7 THEN 150.00
        WHEN 8 THEN 100.00
        WHEN 9 THEN 350.00
    END AS Unit_Price,

    CASE ((n - 1) % 5)
        WHEN 0 THEN 5.00
        WHEN 1 THEN 10.00
        WHEN 2 THEN 15.00
        WHEN 3 THEN 20.00
        WHEN 4 THEN 8.00
    END AS Discount,

    DATE_ADD('2025-01-01', INTERVAL ((n - 1) % 365) DAY)
    AS Sale_Date,

    CASE ((n - 1) % 8)
        WHEN 0 THEN 'Pune Central'
        WHEN 1 THEN 'Mumbai Central'
        WHEN 2 THEN 'Delhi Market'
        WHEN 3 THEN 'Bangalore Store'
        WHEN 4 THEN 'Hyderabad Store'
        WHEN 5 THEN 'Chennai Store'
        WHEN 6 THEN 'Nagpur Store'
        WHEN 7 THEN 'Nashik Store'
    END AS Store

FROM numbers;

-- ============================================================
-- CHECK DATA
-- ============================================================

SELECT COUNT(*) AS Total_Records
FROM retail_sales;

SELECT *
FROM retail_sales
LIMIT 10;


-- ============================================================
-- SQL TASK - 10 QUESTIONS
-- ============================================================

-- Q1. Display all records from the retail_sales table.

select * from retail_sales;


-- Q2. Display all sales where the Unit_Price
--     is greater than 300.

select * from retail_sales
where Unit_Price > 300;


-- Q3. Find all sales where Quantity is greater than 5
--     AND Unit_Price is greater than 200.

select * from retail_sales
where Quantity > 5 and Unit_Price > 200;


-- Q4. Find all sales where Category is 'Grocery'
--     OR Category is 'Beverages'.

select * from retail_sales
where Category in ("Grocery","Beverages");


-- Q5. Display all sales where Store is either
--     'Pune Central', 'Mumbai Central', or 'Delhi Market'.
--     Use the IN operator.

select * from retail_sales
where Store in ("Pune Central","Mumbai Central","Delhi Market");


-- Q6. Display the 10 products with the highest Unit_Price.
--     Sort Unit_Price from highest to lowest.

select * from retail_sales
order by Unit_Price desc
limit 10;


-- Q7. Find the following for the complete sales dataset:
--     a) Total Quantity
--     b) Average Unit Price
--     c) Maximum Unit Price
--     d) Minimum Unit Price

select sum(Quantity) as Total_Quantity from retail_sales;

select avg(Unit_Price) as Avg_Unit_Price from retail_sales;

select max(Unit_Price) as Max_Unit_Price from retail_sales;

select min(Unit_Price) as Min_Unit_Price from retail_sales;


-- Q8. Find the total Quantity sold for each Category.
--     Display Category and Total Quantity.

select Category, sum(Quantity) as Total_Quantity_Sold from retail_sales
group by Category;


-- Q9. Find categories where the total Quantity sold
--     is greater than 1000.
--     Use GROUP BY and HAVING.

select Category, sum(Quantity) as Total_Quantity_Sold from retail_sales
group by Category
having sum(Quantity) > 1000;


-- Q10. Display the 5 sales transactions with the
--      highest Unit_Price.
--      Show Sale_ID, Product, Category, Quantity,
--      Unit_Price and Store.
--      Use ORDER BY and LIMIT.

select Sale_ID, Product, Category, Quantity, Unit_Price, Store from retail_sales
order by Unit_Price desc
limit 5;
