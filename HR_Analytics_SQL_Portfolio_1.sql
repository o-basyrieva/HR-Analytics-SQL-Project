/*
HR Analytics SQL Portfolio Project
All-in-one version for Microsoft SQL Server / SSMS

How to use:
1. Open this file in SQL Server Management Studio.
2. Run the whole script with Execute / F5.
3. The script creates database Portfolio_HR, creates tables, inserts sample data,
   and then runs analytical queries.
*/

------------------------------------------------------------
-- 1. CREATE DATABASE AND TABLES
------------------------------------------------------------

IF DB_ID('Portfolio_HR') IS NULL
BEGIN
    CREATE DATABASE Portfolio_HR;
END;
GO

USE Portfolio_HR;
GO

DROP TABLE IF EXISTS dbo.employees;
DROP TABLE IF EXISTS dbo.departments;
GO

CREATE TABLE dbo.departments (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    department_name NVARCHAR(50) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.employees (
    employee_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(80) NOT NULL,
    country NVARCHAR(50) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 18 AND 70),
    job_title NVARCHAR(80) NOT NULL,
    salary INT NOT NULL CHECK (salary BETWEEN 300 AND 50000),
    hire_date DATE NOT NULL,
    department_id INT NULL,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES dbo.departments(department_id)
);
GO

------------------------------------------------------------
-- 2. INSERT SAMPLE DATA
------------------------------------------------------------

INSERT INTO dbo.departments (department_name) VALUES
('IT'),
('HR'),
('Finance'),
('Sales'),
('Logistics'),
('Production');
GO

INSERT INTO dbo.employees
    (full_name, country, age, job_title, salary, hire_date, department_id)
VALUES
('Anna Schmidt',      'Germany', 28, 'Junior Data Analyst',      3500, '2023-04-15', 1),
('John Miller',       'USA',     34, 'SQL Developer',            5000, '2021-06-10', 1),
('Maria Garcia',      'Spain',   25, 'HR Assistant',             3200, '2024-01-22', 2),
('Ivan Petrenko',     'Ukraine', 41, 'Financial Analyst',        4200, '2019-09-01', 3),
('Kate Wilson',       'USA',     29, 'HR Specialist',            4800, '2022-03-18', 2),
('Oleh Kovalenko',    'Ukraine', 37, 'Accountant',               3900, '2020-11-30', 3),
('Laura Fischer',     'Germany', 45, 'Senior SQL Developer',     6100, '2018-02-05', 1),
('Pedro Martinez',    'Spain',   31, 'Finance Specialist',       3600, '2022-07-12', 3),
('Elena Novak',       'Hungary', 32, 'Reporting Analyst',        4300, '2023-10-02', 1),
('Daniel Nagy',       'Hungary', 39, 'Logistics Coordinator',    3700, '2020-05-20', 5),
('Sofia Rossi',       'Italy',   27, 'Sales Representative',     3400, '2024-02-01', 4),
('Marco Bianchi',     'Italy',   44, 'Sales Manager',            5600, '2017-08-16', 4),
('Olena Shevchenko',  'Ukraine', 30, 'Production Planner',       4100, '2021-12-13', 6),
('Peter Horvath',     'Hungary', 36, 'Production Supervisor',    4600, '2019-04-08', 6),
('Nina Weber',        'Germany', 26, 'IT Support Specialist',    3300, '2024-03-11', 1),
('Robert Brown',      'USA',     50, 'Finance Manager',          6500, '2016-01-25', 3),
('Lucia Fernandez',   'Spain',   33, 'Sales Analyst',            4000, '2022-09-09', 4),
('Marta Kowalska',    'Poland',  29, 'HR Recruiter',             3500, '2023-05-29', 2),
('Adam Nowak',        'Poland',  42, 'Logistics Manager',        5200, '2018-10-03', 5),
('Eva Toth',          'Hungary', 24, 'Production Operator',      2900, '2024-04-17', 6),
('Victor Silva',      'Portugal',35, 'Data Analyst',             4400, '2021-03-07', 1),
('Ana Costa',         'Portugal',38, 'Sales Representative',     3900, '2020-06-23', 4),
('Olga Moroz',        'Ukraine', 46, 'Production Manager',       5700, '2017-11-14', 6),
('Chris Taylor',      'USA',     31, 'Logistics Analyst',        4100, '2022-12-01', 5);
GO

------------------------------------------------------------
-- 3. QUICK DATA CHECK
------------------------------------------------------------

SELECT * FROM dbo.departments;
GO

SELECT * FROM dbo.employees;
GO

------------------------------------------------------------
-- 4. ANALYTICAL QUERIES
------------------------------------------------------------

-- 1. Total number of employees
SELECT COUNT(*) AS total_employees
FROM dbo.employees;
GO

-- 2. Number of employees by country
SELECT
    country,
    COUNT(*) AS employee_count
FROM dbo.employees
GROUP BY country
ORDER BY employee_count DESC, country;
GO

-- 3. Average salary by country
SELECT
    country,
    AVG(salary) AS avg_salary
FROM dbo.employees
GROUP BY country
ORDER BY avg_salary DESC;
GO

-- 4. Departments and their employee count / average salary
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    AVG(e.salary) AS avg_salary,
    MIN(e.salary) AS min_salary,
    MAX(e.salary) AS max_salary
FROM dbo.departments d
LEFT JOIN dbo.employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY avg_salary DESC;
GO

-- 5. Countries where the average salary is higher than 4000
SELECT
    country,
    AVG(salary) AS avg_salary
FROM dbo.employees
GROUP BY country
HAVING AVG(salary) > 4000
ORDER BY avg_salary DESC;
GO

-- 6. Employees with salary higher than the company average
SELECT
    full_name,
    country,
    job_title,
    salary
FROM dbo.employees
WHERE salary > (
    SELECT AVG(salary)
    FROM dbo.employees
)
ORDER BY salary DESC;
GO

-- 7. Department with the highest average salary
SELECT TOP 1
    d.department_name,
    AVG(e.salary) AS avg_salary
FROM dbo.employees e
INNER JOIN dbo.departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY avg_salary DESC;
GO

-- 8. Employee count by department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM dbo.departments d
LEFT JOIN dbo.employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY employee_count DESC;
GO

-- 9. Top paid employee in each department using ROW_NUMBER()
WITH ranked_employees AS (
    SELECT
        d.department_name,
        e.full_name,
        e.job_title,
        e.salary,
        ROW_NUMBER() OVER (
            PARTITION BY d.department_name
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM dbo.employees e
    INNER JOIN dbo.departments d
        ON e.department_id = d.department_id
)
SELECT
    department_name,
    full_name,
    job_title,
    salary
FROM ranked_employees
WHERE salary_rank = 1
ORDER BY salary DESC;
GO

-- 10. Salary comparison with department average
WITH department_salary AS (
    SELECT
        e.employee_id,
        e.full_name,
        d.department_name,
        e.salary,
        AVG(e.salary) OVER (PARTITION BY e.department_id) AS department_avg_salary
    FROM dbo.employees e
    INNER JOIN dbo.departments d
        ON e.department_id = d.department_id
)
SELECT
    full_name,
    department_name,
    salary,
    department_avg_salary,
    salary - department_avg_salary AS difference_from_department_avg
FROM department_salary
ORDER BY department_name, difference_from_department_avg DESC;
GO

-- 11. Employees hired by year
SELECT
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS hired_employees
FROM dbo.employees
GROUP BY YEAR(hire_date)
ORDER BY hire_year;
GO

-- 12. Employee seniority based on hire date
SELECT
    full_name,
    job_title,
    hire_date,
    DATEDIFF(YEAR, hire_date, GETDATE()) AS years_in_company,
    CASE
        WHEN DATEDIFF(YEAR, hire_date, GETDATE()) < 2 THEN 'New employee'
        WHEN DATEDIFF(YEAR, hire_date, GETDATE()) BETWEEN 2 AND 5 THEN 'Experienced'
        ELSE 'Senior employee'
    END AS seniority_group
FROM dbo.employees
ORDER BY hire_date;
GO
