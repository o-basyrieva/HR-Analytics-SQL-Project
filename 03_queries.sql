/*
HR Analytics SQL Portfolio Project
Step 3: Analytical queries

Skills demonstrated:
- filtering
- aggregation
- GROUP BY / HAVING
- INNER JOIN / LEFT JOIN
- subqueries
- CTE
- window functions
*/

USE Portfolio_HR;
GO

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
