-- ============================================================
-- SQL TASK 3 - HEALTHCARE / HOSPITAL ANALYSIS
-- ============================================================

CREATE DATABASE healthcare_task;
USE healthcare_task;

-- ============================================================
-- CREATE TABLE
-- ============================================================

CREATE TABLE hospital_patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(20),
    Disease VARCHAR(50),
    Doctor VARCHAR(100),
    Treatment_Cost DECIMAL(12,2),
    City VARCHAR(50)
);

-- ============================================================
-- INSERT 1000 RECORDS
-- ============================================================

INSERT INTO hospital_patients
(Patient_ID, Patient_Name, Age, Gender, Disease, Doctor,
 Treatment_Cost, City)

WITH RECURSIVE numbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 1000
)

SELECT
    n AS Patient_ID,

    CONCAT('Patient_', n) AS Patient_Name,

    18 + ((n * 7) % 63) AS Age,

    CASE ((n - 1) % 2)
        WHEN 0 THEN 'Male'
        WHEN 1 THEN 'Female'
    END AS Gender,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 'Diabetes'
        WHEN 1 THEN 'Hypertension'
        WHEN 2 THEN 'Heart Disease'
        WHEN 3 THEN 'Asthma'
        WHEN 4 THEN 'Cancer'
        WHEN 5 THEN 'Fever'
        WHEN 6 THEN 'Arthritis'
        WHEN 7 THEN 'Kidney Disease'
        WHEN 8 THEN 'Migraine'
        WHEN 9 THEN 'Pneumonia'
    END AS Disease,

    CASE ((n - 1) % 8)
        WHEN 0 THEN 'Dr. Sharma'
        WHEN 1 THEN 'Dr. Mehta'
        WHEN 2 THEN 'Dr. Patil'
        WHEN 3 THEN 'Dr. Gupta'
        WHEN 4 THEN 'Dr. Joshi'
        WHEN 5 THEN 'Dr. Singh'
        WHEN 6 THEN 'Dr. Kulkarni'
        WHEN 7 THEN 'Dr. Verma'
    END AS Doctor,

    CASE ((n - 1) % 10)
        WHEN 0 THEN 75000.00
        WHEN 1 THEN 45000.00
        WHEN 2 THEN 125000.00
        WHEN 3 THEN 35000.00
        WHEN 4 THEN 250000.00
        WHEN 5 THEN 15000.00
        WHEN 6 THEN 55000.00
        WHEN 7 THEN 110000.00
        WHEN 8 THEN 25000.00
        WHEN 9 THEN 85000.00
    END AS Treatment_Cost,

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
FROM hospital_patients;

SELECT *
FROM hospital_patients
LIMIT 10;


-- ============================================================
-- SQL TASK - 10 QUESTIONS
-- ============================================================

-- Q1. Display all records from the hospital_patients table.

select * from hospital_patients;


-- Q2. Display all patients whose Age is greater than 60.

select * from hospital_patients
where Age > 60;


-- Q3. Find all patients who are 'Female'
--     AND whose Treatment_Cost is greater than 50000.

select * from hospital_patients
where Gender = "Female" and Treatment_Cost > 50000;


-- Q4. Find all patients who have either 'Diabetes'
--     OR 'Heart Disease'.

select * from hospital_patients
where Disease in ("Diabetes","Heart Disease");


-- Q5. Display all patients whose City is either
--     'Mumbai', 'Pune', or 'Delhi'.
--     Use the IN operator.

select * from hospital_patients
where City in ("Mumbai","Pune","Delhi");


-- Q6. Display the 10 patients with the highest
--     Treatment_Cost.
--     Sort Treatment_Cost from highest to lowest.

select * from hospital_patients
order by Treatment_Cost desc
limit 10;


-- Q7. Find the following for the complete dataset:
--     a) Total Treatment Cost
--     b) Average Treatment Cost
--     c) Maximum Treatment Cost
--     d) Minimum Treatment Cost

select sum(Treatment_Cost) as Total_Treatment_Cost from hospital_patients;

 select Avg(Treatment_Cost) as Avg_Treatment_Cost from hospital_patients;
 
 select max(Treatment_Cost) as max_Treatment_Cost from hospital_patients;
 
 select min(Treatment_Cost) as min_Treatment_Cost from hospital_patients;
 

-- Q8. Find the total Treatment_Cost for each Disease.
--     Display Disease and Total Treatment Cost.

select Disease, sum(Treatment_Cost) as total_Treatment_Cost
from hospital_patients
group by Disease;


-- Q9. Find diseases where the total Treatment_Cost
--     is greater than 5000000.
--     Use GROUP BY and HAVING.

select Disease, sum(Treatment_Cost) as total_Treatment_Cost from hospital_patients
group by Disease
having sum(Treatment_Cost) > 5000000;


-- Q10. Display the 5 patients with the highest
--      Treatment_Cost.
--      Show Patient_ID, Patient_Name, Disease,
--      Doctor, Treatment_Cost and City.
--      Use ORDER BY and LIMIT.

select Patient_ID, Patient_Name, Disease, Doctor, Treatment_Cost, City from hospital_patients
order by Treatment_Cost desc
limit 5;

