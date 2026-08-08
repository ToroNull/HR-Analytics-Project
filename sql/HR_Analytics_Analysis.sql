-- =====================================
-- HR Analytics SQL Analysis
-- Dataset: IBM HR Analytics Employee Attrition & Performance
-- Tool: SQLite
-- =====================================

-- =====================================
-- 1. General Employee Analysis
-- =====================================

-- Total number of employees

SELECT
    COUNT(EmployeeNumber) AS total_employees
FROM Employees;

-- Employee count by department

SELECT
    Department,
    COUNT(EmployeeNumber) AS calisan_sayisi
FROM Employees
GROUP BY Department;

-- Employee count by job role

SELECT
    JobRole,
    COUNT(*) AS calisan_sayisi
FROM Employees
GROUP BY JobRole
ORDER BY calisan_sayisi DESC;

-- Employee count by age

SELECT
    Age,
    COUNT(*) AS calisan_sayisi
FROM Employees
GROUP BY Age
ORDER BY Age;

-- Employee count by gender

SELECT
    Gender,
    COUNT(*) AS calisan_sayisi
FROM Employees
GROUP BY Gender;

-- =====================================
-- 2. Attrition Analysis
-- =====================================

-- Total employees who left the company

SELECT
    COUNT(*) AS ayrilan_sayisi
FROM Employees
WHERE Attrition = 'Yes';

-- Overall attrition rate

SELECT
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_orani
FROM Employees;

-- Attrition rate by department

SELECT
    Department,
    COUNT(*) AS toplam_calisan,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS ayrilan_sayisi,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_orani
FROM Employees
GROUP BY Department;

-- Attrition rate by job role

SELECT
    JobRole,
    COUNT(*) AS toplam_calisan,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS ayrilan_sayisi,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_orani
FROM Employees
GROUP BY JobRole
ORDER BY attrition_orani DESC;

-- Attrition by overtime

SELECT
    OverTime,
    COUNT(*) AS toplam_calisan,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS ayrilan_sayisi,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_orani
FROM Employees
GROUP BY OverTime;

-- =====================================
-- 3. Salary Analysis
-- =====================================

-- Average salary by department

SELECT
    Department,
    AVG(MonthlyIncome) AS ortalama_maas
FROM Employees
GROUP BY Department
ORDER BY ortalama_maas DESC;

-- Average salary by job role

SELECT
    JobRole,
    AVG(MonthlyIncome) AS ortalama_maas
FROM Employees
GROUP BY JobRole
ORDER BY ortalama_maas DESC;

-- Average salary by overtime status

SELECT
    OverTime,
    AVG(MonthlyIncome) AS ortalama_maas
FROM Employees
GROUP BY OverTime;

-- Maximum and minimum salary by department

SELECT
    Department,
    MAX(MonthlyIncome) AS max_maas,
    MIN(MonthlyIncome) AS min_maas
FROM Employees
GROUP BY Department;

-- Employees earning above their department average salary

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome
FROM Employees e
WHERE MonthlyIncome > (
    SELECT AVG(MonthlyIncome)
    FROM Employees
    WHERE Department = e.Department
);

-- =====================================
-- 4. Advanced SQL Analysis
-- Subquery / CTE / Window Functions
-- =====================================

-- Highest paid employee(s) by department

SELECT
    Department,
    EmployeeNumber,
    JobRole,
    MonthlyIncome
FROM Employees e
WHERE MonthlyIncome = (
    SELECT MAX(MonthlyIncome)
    FROM Employees
    WHERE Department = e.Department
);

-- Employees below department average salary who left the company

SELECT
    Department,
    EmployeeNumber,
    JobRole,
    MonthlyIncome,
    Attrition
FROM Employees e
WHERE MonthlyIncome < (
    SELECT AVG(MonthlyIncome)
    FROM Employees
    WHERE Department = e.Department
)
AND Attrition = 'Yes';

-- Department average salary using CTE

WITH departman_maas AS (
    SELECT
        Department,
        AVG(MonthlyIncome) AS ortalama_maas
    FROM Employees
    GROUP BY Department
)

SELECT *
FROM departman_maas
WHERE ortalama_maas > 5000;

-- Employee count and average salary by department using CTE

WITH departman_analiz AS (
    SELECT
        Department,
        COUNT(*) AS calisan_sayisi,
        AVG(MonthlyIncome) AS ortalama_maas
    FROM Employees
    GROUP BY Department
)

SELECT *
FROM departman_analiz;

-- Salary ranking within each department

SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    RANK() OVER(
        PARTITION BY Department
        ORDER BY MonthlyIncome DESC
    ) AS maas_sirasi
FROM Employees;

-- Department average salary with employee details

SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    AVG(MonthlyIncome) OVER(
        PARTITION BY Department
    ) AS departman_ortalama_maas
FROM Employees;

-- Department employee count with employee details

SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    COUNT(*) OVER(
        PARTITION BY Department
    ) AS departman_calisan_sayisi
FROM Employees;

-- Top 3 highest paid employees per department

SELECT *
FROM (
    SELECT
        EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        ROW_NUMBER() OVER(
            PARTITION BY Department
            ORDER BY MonthlyIncome DESC
        ) AS siralama
    FROM Employees
)
WHERE siralama <= 3;

