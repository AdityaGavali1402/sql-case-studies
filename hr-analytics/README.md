# HR / Employee Analysis

> Salary, department and experience analysis of 1,000 employees using core SQL.

## Business Problem

An HR team wants to understand pay levels across departments, identify high earners and experienced staff, and see how salary is distributed across cities and roles.

## Dataset

Table: `employees` (1,000 rows, generated with a recursive CTE so the whole project is reproducible).

| Column | Type | Description |
|---|---|---|
| Employee_ID | INT (PK) | Unique employee number |
| Employee_Name | VARCHAR(100) | Employee name |
| Department | VARCHAR(50) | Department (8 departments) |
| Job_Role | VARCHAR(50) | Job title |
| Salary | DECIMAL(12,2) | Salary in INR |
| Experience | INT | Years of experience (1 to 15) |
| Gender | VARCHAR(20) | Male or Female |
| City | VARCHAR(50) | Work city (10 cities) |

## Skills Demonstrated

`SELECT` · `WHERE` · `AND / OR` · `IN` · `ORDER BY` · `LIMIT` · Aggregate functions (`SUM`, `AVG`, `MAX`, `MIN`) · `GROUP BY` · `HAVING` · Column aliases · Recursive CTE (data generation)

## Questions and Solutions

### Q1. View all employees *(Basic)*

**Business question:** Show every record in the table.

```sql
SELECT * FROM employees;
```

**Output**

*1,000 rows returned. First 3 shown:*

| Employee_ID | Employee_Name | Department | Job_Role | Salary | Experience | Gender | City |
|---|---|---|---|---|---|---|---|
| 1 | Employee_1 | IT | Software Developer | 45,000 | 4 | Male | Mumbai |
| 2 | Employee_2 | HR | HR Executive | 55,000 | 7 | Female | Pune |
| 3 | Employee_3 | Finance | Financial Analyst | 65,000 | 10 | Male | Delhi |


**Insight:** The table holds 1,000 employees across 8 departments, 8 job roles and 10 cities.

---

### Q2. High earners *(Basic)*

**Business question:** Which employees earn more than ₹100,000?

```sql
SELECT *
FROM employees
WHERE Salary > 100000;
```

**Output**

*400 rows returned. First 3 shown:*

| Employee_ID | Employee_Name | Department | Job_Role | Salary | Experience | Gender | City |
|---|---|---|---|---|---|---|---|
| 7 | Employee_7 | Data Analytics | Data Analyst | 110,000 | 7 | Male | Kolkata |
| 8 | Employee_8 | Management | Project Manager | 125,000 | 10 | Female | Ahmedabad |
| 9 | Employee_9 | IT | Software Developer | 145,000 | 13 | Male | Nagpur |


**Insight:** 400 employees (40%) earn above ₹100,000.

---

### Q3. Experienced IT staff *(Basic)*

**Business question:** Which IT employees have more than 5 years of experience?

```sql
SELECT *
FROM employees
WHERE Department = 'IT'
  AND Experience > 5;
```

**Output**

*75 rows returned. First 3 shown:*

| Employee_ID | Employee_Name | Department | Job_Role | Salary | Experience | Gender | City |
|---|---|---|---|---|---|---|---|
| 9 | Employee_9 | IT | Software Developer | 145,000 | 13 | Male | Nagpur |
| 17 | Employee_17 | IT | Software Developer | 110,000 | 7 | Male | Kolkata |
| 33 | Employee_33 | IT | Software Developer | 65,000 | 10 | Male | Delhi |


**Insight:** 75 of the 125 IT employees (60%) have more than 5 years of experience, so the IT team is relatively senior.

---

### Q4. Finance and Marketing teams *(Basic)*

**Business question:** Show employees in Finance or Marketing.

```sql
SELECT *
FROM employees
WHERE Department IN ('Finance', 'Marketing');
```

**Output**

*250 rows returned. First 3 shown:*

| Employee_ID | Employee_Name | Department | Job_Role | Salary | Experience | Gender | City |
|---|---|---|---|---|---|---|---|
| 3 | Employee_3 | Finance | Financial Analyst | 65,000 | 10 | Male | Delhi |
| 5 | Employee_5 | Marketing | Marketing Executive | 85,000 | 1 | Male | Hyderabad |
| 11 | Employee_11 | Finance | Financial Analyst | 45,000 | 4 | Male | Mumbai |


**Insight:** 250 employees (25%) work in these two departments, 125 each.

---

### Q5. Employees in three cities *(Basic)*

**Business question:** Show employees in Mumbai, Pune or Bangalore.

```sql
SELECT *
FROM employees
WHERE City IN ('Mumbai', 'Pune', 'Bangalore');
```

**Output**

*300 rows returned. First 3 shown:*

| Employee_ID | Employee_Name | Department | Job_Role | Salary | Experience | Gender | City |
|---|---|---|---|---|---|---|---|
| 1 | Employee_1 | IT | Software Developer | 45,000 | 4 | Male | Mumbai |
| 2 | Employee_2 | HR | HR Executive | 55,000 | 7 | Female | Pune |
| 4 | Employee_4 | Sales | Sales Executive | 75,000 | 13 | Female | Bangalore |


**Insight:** 300 employees (30%) are based in these three cities.

---

### Q6. Top 10 highest salaries *(Basic)*

**Business question:** Who are the 10 highest-paid employees?

```sql
SELECT *
FROM employees
ORDER BY Salary DESC
LIMIT 10;
```

**Output**

| Employee_ID | Department | Salary | City |
|---|---|---|---|
| 10 | HR | 180,000 | Nashik |
| 20 | Sales | 180,000 | Nashik |
| 30 | Operations | 180,000 | Nashik |
| 40 | Management | 180,000 | Nashik |
| 50 | HR | 180,000 | Nashik |
| 60 | Sales | 180,000 | Nashik |
| 70 | Operations | 180,000 | Nashik |
| 80 | Management | 180,000 | Nashik |
| 90 | HR | 180,000 | Nashik |
| 100 | Sales | 180,000 | Nashik |


**Insight:** All 10 earn ₹180,000, the top salary band, and all of them are in Nashik.

> **Note:** The top 10 rows all share the same value, so which 10 rows MySQL returns is arbitrary. Adding a tie-breaker (for example `ORDER BY Salary DESC, Employee_ID`) makes the result repeatable.

---

### Q7. Overall salary statistics *(Intermediate)*

**Business question:** What are the total, average, maximum and minimum salaries?

```sql
SELECT SUM(Salary) AS Total_Salary FROM employees;
SELECT AVG(Salary) AS Avg_Salary   FROM employees;
SELECT MAX(Salary) AS Max_Salary   FROM employees;
SELECT MIN(Salary) AS Min_Salary   FROM employees;
```

**Output**

| Total_Salary | Avg_Salary | Max_Salary | Min_Salary |
|---|---|---|---|
| 98,000,000 | 98,000 | 180,000 | 45,000 |


**Insight:** The total salary bill is ₹98 million with an average of ₹98,000. The top salary is 4 times the lowest (₹180,000 vs ₹45,000).

> **Note:** The four queries are combined into one result table here for readability.

---

### Q8. Average salary by department *(Intermediate)*

**Business question:** What is the average salary in each department?

```sql
SELECT Department, AVG(Salary) AS Avg_Salary
FROM employees
GROUP BY Department;
```

**Output**

| Department | Avg_Salary |
|---|---|
| Sales | 106,000 |
| Operations | 106,000 |
| Management | 106,000 |
| HR | 106,000 |
| Marketing | 90,000 |
| IT | 90,000 |
| Finance | 90,000 |
| Data Analytics | 90,000 |


**Insight:** Four departments (HR, Operations, Sales, Management) average ₹106,000, while the other four (IT, Finance, Marketing, Data Analytics) average ₹90,000, a gap of ₹16,000.

---

### Q9. Departments with average salary above ₹90,000 *(Intermediate)*

**Business question:** Which departments have an average salary above ₹90,000?

```sql
SELECT Department, AVG(Salary) AS Avg_Salary
FROM employees
GROUP BY Department
HAVING AVG(Salary) > 90000;
```

**Output**

| Department | Avg_Salary |
|---|---|
| HR | 106,000 |
| Management | 106,000 |
| Operations | 106,000 |
| Sales | 106,000 |


**Insight:** HR, Management, Operations and Sales qualify. The other four sit at exactly ₹90,000, which is not greater than the threshold, so strict `>` excludes them.

---

### Q10. Top 5 earners with key details *(Intermediate)*

**Business question:** Show the 5 highest-paid employees with ID, name, department, role, salary and city.

```sql
SELECT Employee_ID, Employee_Name, Department,
       Job_Role, Salary, City
FROM employees
ORDER BY Salary DESC
LIMIT 5;
```

**Output**

| Employee_ID | Employee_Name | Department | Job_Role | Salary | City |
|---|---|---|---|---|---|
| 10 | Employee_10 | HR | HR Executive | 180,000 | Nashik |
| 20 | Employee_20 | Sales | Sales Executive | 180,000 | Nashik |
| 30 | Employee_30 | Operations | Operations Manager | 180,000 | Nashik |
| 40 | Employee_40 | Management | Project Manager | 180,000 | Nashik |
| 50 | Employee_50 | HR | HR Executive | 180,000 | Nashik |


**Insight:** The top earners span HR, Sales, Operations and Management roles, all at ₹180,000 in Nashik, so top pay is not limited to technical roles.

> **Note:** The top 10 rows all share the same value, so which 10 rows MySQL returns is arbitrary. Adding a tie-breaker (for example `ORDER BY Salary DESC, Employee_ID`) makes the result repeatable.

---

## Key Takeaways

- The salary bill is ₹98 million; the average salary is ₹98,000.
- HR, Operations, Sales and Management average ₹106,000, which is ₹16,000 above the other four departments.
- 40% of employees earn more than ₹100,000.
- `HAVING AVG(...)` filters at department level, which a plain `WHERE` cannot do.

## Files

- [`hr_analysis.sql`](./hr_analysis.sql): table creation, data generation and all 10 queries

## Tools Used

MySQL 8 (MySQL Workbench)

[← Back to all case studies](../README.md)
