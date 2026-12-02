# Retail / Supermarket Sales Analysis

> Product, category and store analysis of 1,000 supermarket sales using core SQL.

## Business Problem

A supermarket chain wants to know which products and categories sell the most, where its highest-priced items sit, and how sales are spread across stores.

## Dataset

Table: `retail_sales` (1,000 rows, generated with a recursive CTE so the whole project is reproducible).

| Column | Type | Description |
|---|---|---|
| Sale_ID | INT (PK) | Unique sale number |
| Product | VARCHAR(100) | Product name (10 products) |
| Category | VARCHAR(50) | Grocery, Dairy, Personal Care, Beverages or Food |
| Quantity | INT | Units sold (1 to 10) |
| Unit_Price | DECIMAL(10,2) | Price per unit in INR |
| Discount | DECIMAL(5,2) | Discount percentage |
| Sale_Date | DATE | Sale date during 2025 |
| Store | VARCHAR(50) | Store name (8 stores) |

## Skills Demonstrated

`SELECT` · `WHERE` · `AND / OR` · `IN` · `ORDER BY` · `LIMIT` · Aggregate functions (`SUM`, `AVG`, `MAX`, `MIN`) · `GROUP BY` · `HAVING` · Column aliases · Recursive CTE (data generation)

## Questions and Solutions

### Q1. View all sales *(Basic)*

**Business question:** Show every record in the table.

```sql
SELECT * FROM retail_sales;
```

**Output**

*1,000 rows returned. First 3 shown:*

| Sale_ID | Product | Category | Quantity | Unit_Price | Discount | Sale_Date | Store |
|---|---|---|---|---|---|---|---|
| 1 | Rice | Grocery | 4 | 1200 | 5 | 2025-01-01 | Pune Central |
| 2 | Wheat Flour | Dairy | 7 | 450 | 10 | 2025-01-02 | Mumbai Central |
| 3 | Cooking Oil | Personal Care | 10 | 180 | 15 | 2025-01-03 | Delhi Market |


**Insight:** The table holds 1,000 sales across 10 products, 5 categories and 8 stores.

---

### Q2. High unit-price sales *(Basic)*

**Business question:** Which sales have a unit price above ₹300?

```sql
SELECT *
FROM retail_sales
WHERE Unit_Price > 300;
```

**Output**

*300 rows returned. First 3 shown:*

| Sale_ID | Product | Category | Quantity | Unit_Price | Discount | Sale_Date | Store |
|---|---|---|---|---|---|---|---|
| 1 | Rice | Grocery | 4 | 1200 | 5 | 2025-01-01 | Pune Central |
| 2 | Wheat Flour | Dairy | 7 | 450 | 10 | 2025-01-02 | Mumbai Central |
| 10 | Coffee | Food | 1 | 350 | 8 | 2025-01-10 | Mumbai Central |


**Insight:** 300 sales (30%) involve premium items (Rice, Wheat Flour or Coffee).

---

### Q3. Bulk purchases of pricey items *(Basic)*

**Business question:** Which sales have quantity above 5 and unit price above ₹200?

```sql
SELECT *
FROM retail_sales
WHERE Quantity > 5
  AND Unit_Price > 200;
```

**Output**

*200 rows returned. First 3 shown:*

| Sale_ID | Product | Category | Quantity | Unit_Price | Discount | Sale_Date | Store |
|---|---|---|---|---|---|---|---|
| 2 | Wheat Flour | Dairy | 7 | 450 | 10 | 2025-01-02 | Mumbai Central |
| 6 | Shampoo | Grocery | 9 | 250 | 5 | 2025-01-06 | Chennai Store |
| 12 | Wheat Flour | Dairy | 7 | 450 | 10 | 2025-01-12 | Bangalore Store |


**Insight:** 200 sales (20%) combine bulk quantity with a higher price, which are the most valuable transactions for revenue.

---

### Q4. Grocery and Beverages *(Basic)*

**Business question:** Show sales in the Grocery or Beverages categories.

```sql
SELECT *
FROM retail_sales
WHERE Category IN ('Grocery', 'Beverages');
```

**Output**

*400 rows returned. First 3 shown:*

| Sale_ID | Product | Category | Quantity | Unit_Price | Discount | Sale_Date | Store |
|---|---|---|---|---|---|---|---|
| 1 | Rice | Grocery | 4 | 1200 | 5 | 2025-01-01 | Pune Central |
| 4 | Milk | Beverages | 3 | 70 | 20 | 2025-01-04 | Bangalore Store |
| 6 | Shampoo | Grocery | 9 | 250 | 5 | 2025-01-06 | Chennai Store |


**Insight:** These two categories account for 400 sales (40%).

---

### Q5. Sales in three stores *(Basic)*

**Business question:** Show sales from Pune Central, Mumbai Central or Delhi Market.

```sql
SELECT *
FROM retail_sales
WHERE Store IN ('Pune Central', 'Mumbai Central', 'Delhi Market');
```

**Output**

*375 rows returned. First 3 shown:*

| Sale_ID | Product | Category | Quantity | Unit_Price | Discount | Sale_Date | Store |
|---|---|---|---|---|---|---|---|
| 1 | Rice | Grocery | 4 | 1200 | 5 | 2025-01-01 | Pune Central |
| 2 | Wheat Flour | Dairy | 7 | 450 | 10 | 2025-01-02 | Mumbai Central |
| 3 | Cooking Oil | Personal Care | 10 | 180 | 15 | 2025-01-03 | Delhi Market |


**Insight:** These three stores make 375 sales (37.5%), 125 each, which matches their share of 3 out of 8 stores.

---

### Q6. Top 10 highest unit prices *(Basic)*

**Business question:** Which are the 10 highest unit-price sales?

```sql
SELECT *
FROM retail_sales
ORDER BY Unit_Price DESC
LIMIT 10;
```

**Output**

| Sale_ID | Product | Unit_Price | Store |
|---|---|---|---|
| 1 | Rice | 1200 | Pune Central |
| 11 | Rice | 1200 | Delhi Market |
| 21 | Rice | 1200 | Hyderabad Store |
| 31 | Rice | 1200 | Nagpur Store |
| 41 | Rice | 1200 | Pune Central |
| 51 | Rice | 1200 | Delhi Market |
| 61 | Rice | 1200 | Hyderabad Store |
| 71 | Rice | 1200 | Nagpur Store |
| 81 | Rice | 1200 | Pune Central |
| 91 | Rice | 1200 | Delhi Market |


**Insight:** All 10 rows are Rice at ₹1,200 per unit, the highest-priced product.

> **Note:** The top 10 rows all share the same value, so which 10 rows MySQL returns is arbitrary. Adding a tie-breaker (for example `ORDER BY Unit_Price DESC, Sale_ID`) makes the result repeatable.

---

### Q7. Overall sales statistics *(Intermediate)*

**Business question:** What are the total quantity, average, maximum and minimum unit price?

```sql
SELECT SUM(Quantity)   AS Total_Quantity    FROM retail_sales;
SELECT AVG(Unit_Price) AS Avg_Unit_Price    FROM retail_sales;
SELECT MAX(Unit_Price) AS Max_Unit_Price    FROM retail_sales;
SELECT MIN(Unit_Price) AS Min_Unit_Price    FROM retail_sales;
```

**Output**

| Total_Quantity | Avg_Unit_Price | Max_Unit_Price | Min_Unit_Price |
|---|---|---|---|
| 5500 | 288 | 1200 | 50 |


**Insight:** 5,500 units were sold at an average unit price of ₹288. Prices range from ₹50 to ₹1,200, a 24x spread.

> **Note:** The four queries are combined into one result table here for readability. Total Quantity uses SUM(Quantity), as the question asks.

---

### Q8. Quantity sold by category *(Intermediate)*

**Business question:** How many units were sold in each category?

```sql
SELECT Category, SUM(Quantity) AS Total_Quantity_Sold
FROM retail_sales
GROUP BY Category;
```

**Output**

| Category | Total_Quantity_Sold |
|---|---|
| Personal Care | 1500 |
| Grocery | 1300 |
| Beverages | 1100 |
| Dairy | 900 |
| Food | 700 |


**Insight:** Personal Care leads with 1,500 units and Food is lowest with 700, so the best category sells more than double the weakest.

---

### Q9. Categories above 1,000 units *(Intermediate)*

**Business question:** Which categories sold more than 1,000 units?

```sql
SELECT Category, SUM(Quantity) AS Total_Quantity_Sold
FROM retail_sales
GROUP BY Category
HAVING SUM(Quantity) > 1000;
```

**Output**

| Category | Total_Quantity_Sold |
|---|---|
| Personal Care | 1500 |
| Grocery | 1300 |
| Beverages | 1100 |


**Insight:** Personal Care (1,500), Grocery (1,300) and Beverages (1,100) pass 1,000 units. Dairy (900) and Food (700) do not.

---

### Q10. Top 5 sales with key details *(Intermediate)*

**Business question:** Show the 5 highest unit-price sales with ID, product, category, quantity, price and store.

```sql
SELECT Sale_ID, Product, Category,
       Quantity, Unit_Price, Store
FROM retail_sales
ORDER BY Unit_Price DESC
LIMIT 5;
```

**Output**

| Sale_ID | Product | Category | Quantity | Unit_Price | Store |
|---|---|---|---|---|---|
| 1 | Rice | Grocery | 4 | 1200 | Pune Central |
| 11 | Rice | Grocery | 4 | 1200 | Delhi Market |
| 21 | Rice | Grocery | 4 | 1200 | Hyderabad Store |
| 31 | Rice | Grocery | 4 | 1200 | Nagpur Store |
| 41 | Rice | Grocery | 4 | 1200 | Pune Central |


**Insight:** The top five are all Rice sales at ₹1,200 across different stores, so the highest-priced product sells broadly rather than in one location.

> **Note:** The top 10 rows all share the same value, so which 10 rows MySQL returns is arbitrary. Adding a tie-breaker (for example `ORDER BY Unit_Price DESC, Sale_ID`) makes the result repeatable.

---

## Key Takeaways

- 5,500 units sold; the average unit price is ₹288.
- Personal Care (1,500 units) and Grocery (1,300 units) are the volume leaders; Food is the weakest (700 units).
- Rice (₹1,200) is the highest-priced product; Biscuits (₹50) the lowest.
- Every store records about the same number of sales (125), so performance is evenly spread.

## Files

- [`retail.sql`](./retail.sql): table creation, data generation and all 10 queries

## Tools Used

MySQL 8 (MySQL Workbench)

[← Back to all case studies](../README.md)
