-- ============================================================
-- SQL TASK 4 - EMPLOYEE / HR ANALYSIS
-- ============================================================

CREATE DATABASE hr_task;
USE hr_task;

-- ============================================================
-- CREATE TABLE
-- ============================================================

CREATE TABLE employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Salary DECIMAL(12,2),
    Experience INT,
    Gender VARCHAR(20),
    City VARCHAR(50)
);

-- ============================================================
-- INSERT 1000 RECORDS
-- ============================================================

INSERT INTO employees
(Employee_ID, Employee_Name, Department, Job_Role, Salary,
 Experience, Gender, City)

WITH RECURSIVE numbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 1000
)

SELECT
    n AS Employee_ID,

    CONCAT('Employee_', n) AS Employee_Name,

    CASE ((n - 1) % 8)
        WHEN 0 THEN 'IT'
        WHEN 1 THEN 'HR'
        WHEN 2 THEN 'Finance'
        WHEN 3 THEN 'Sales'
        WHEN 4 THEN 'Marketing'
        WHEN 5 THEN 'Operations'
        WHEN 6 THEN 'Data Analytics'
        WHEN 7 THEN 'Management'
    END AS Department,

    CASE ((n - 1) % 8)
        WHEN 0 THEN 'Software Developer'
        WHEN 1 THEN 'HR Executive'
        WHEN 2 THEN 'Financial Analyst'
        WHEN 3 THEN 'Sales Executive'
        WHEN 4 THEN 'Marketing Executive'
        WHEN 5 THEN 'Operations Manager'
        WHEN 6 THEN 'Data Analyst'
        WHEN 7 THEN 'Project Manager'
    END AS Job_Role,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 45000.00
        WHEN 1 THEN 55000.00
        WHEN 2 THEN 65000.00
        WHEN 3 THEN 75000.00
        WHEN 4 THEN 85000.00
        WHEN 5 THEN 95000.00
        WHEN 6 THEN 110000.00
        WHEN 7 THEN 125000.00
        WHEN 8 THEN 145000.00
        WHEN 9 THEN 180000.00
    END AS Salary,

    1 + ((n * 3) % 15) AS Experience,

    CASE ((n - 1) % 2)
        WHEN 0 THEN 'Male'
        WHEN 1 THEN 'Female'
    END AS Gender,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 'Mumbai'
        WHEN 1 THEN 'Pune'
        WHEN 2 THEN 'Delhi'
        WHEN 3 THEN 'Bangalore'
        WHEN 4 THEN 'Hyderabad'
        WHEN 5 THEN 'Chennai'
        WHEN 6 THEN 'Kolkata'
        WHEN 7 THEN 'Ahmedabad'
        WHEN 8 THEN 'Nagpur'
        WHEN 9 THEN 'Nashik'
    END AS City

FROM numbers;

-- ============================================================
-- CHECK DATA
-- ============================================================

SELECT COUNT(*) AS Total_Records
FROM employees;

SELECT *
FROM employees
LIMIT 10;


-- ============================================================
-- SQL TASK - 10 QUESTIONS
-- ============================================================

-- Q1. Display all records from the employees table.

select * from employees;


-- Q2. Display all employees whose Salary is greater than 100000.

select * from employees 
where Salary > 100000;


-- Q3. Find all employees who belong to the 'IT' department
--     AND have more than 5 years of Experience.

select * from employees
where Department = "IT" and Experience > 5;


-- Q4. Find all employees who belong to either
--     the 'Finance' OR 'Marketing' department.

select * from employees
where Department in ("Finance","Marketing");


-- Q5. Display all employees whose City is either
--     'Mumbai', 'Pune', or 'Bangalore'.
--     Use the IN operator.

select * from employees
where City in ("Mumbai","Pune","Bangalore");


-- Q6. Display the 10 employees with the highest Salary.
--     Sort Salary from highest to lowest.

select * from employees
order by salary desc
limit 10;


-- Q7. Find the following for the complete employee dataset:
--     a) Total Salary
--     b) Average Salary
--     c) Maximum Salary
--     d) Minimum Salary

select sum(Salary) as Total_Salary from employees;

select avg(Salary) as Avg_Salary from employees;

select max(Salary) as max_Salary from employees;

select min(Salary) as min_Salary from employees;


-- Q8. Find the average Salary for each Department.
--     Display Department and Average Salary.

 select Department, avg(Salary) as Avg_Salary from employees
 group by Department;
 

-- Q9. Find departments where the average Salary
--     is greater than 90000.
--     Use GROUP BY and HAVING.

select Department, avg(Salary) as avg_Salary from employees
group by Department
having avg(Salary) > 90000;


-- Q10. Display the 5 highest-paid employees.
--      Show Employee_ID, Employee_Name, Department,
--      Job_Role, Salary and City.
--      Use ORDER BY and LIMIT.

select Employee_ID, Employee_Name, Department, Job_Role, Salary, City from employees
order by Salary desc
limit 5;
