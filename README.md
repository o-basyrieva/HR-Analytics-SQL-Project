# HR Analytics SQL Project

## Project Overview

This project demonstrates a small HR analytics database created in Microsoft SQL Server.

The database contains information about employees and departments and is used to answer basic HR and salary-related business questions.

The project includes database creation, table relationships, constraints, sample data, and analytical SQL queries.

---

## Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL

---

## Database Structure

The database is called:

```sql
Portfolio_HR
```

It contains two main tables:

### departments

Stores department information.

| Column | Description |
|---|---|
| department_id | Unique department ID |
| department_name | Department name |

### employees

Stores employee information.

| Column | Description |
|---|---|
| employee_id | Unique employee ID |
| full_name | Employee full name |
| country | Employee country |
| age | Employee age |
| job_title | Employee job title |
| salary | Employee salary |
| hire_date | Employee hire date |
| department_id | Related department ID |

---

## Relationship

The `employees` table is connected to the `departments` table through a foreign key:

```sql
employees.department_id -> departments.department_id
```

This allows employee data to be analyzed together with department data.

---

## SQL Skills Demonstrated

This project demonstrates the following SQL skills:

- Creating a database
- Creating tables
- Primary keys
- Foreign keys
- CHECK constraints
- IDENTITY columns
- INSERT INTO statements
- SELECT queries
- JOINs
- GROUP BY
- ORDER BY
- Aggregate functions: COUNT, AVG, MIN, MAX
- Common Table Expressions (CTE)
- Window functions
- Salary comparison analysis

---

## Business Questions Answered

The SQL queries in this project answer questions such as:

- How many employees work in each department?
- What is the average salary by department?
- What are the minimum and maximum salaries in each department?
- Which departments have the highest average salary?
- How does each employee's salary compare to the average salary in their department?
- Which employees earn more or less than their department average?

---

## Project Files

```text
HR_Analytics_SQL_Project
│
├── 01_schema.sql
├── 02_data.sql
├── 03_queries.sql
├── HR_Analytics_SQL_Portfolio_1.sql
├── README.md
│
└── screenshots
    ├── 01_create_tables.png
    ├── 02_insert_data.png
    ├── 03_data_check_results.png
    ├── 04_department_salary_analytics.png
    └── 05_salary_vs_department_average.png
```

## File Description

| File | Description |
|---|---|
| `01_schema.sql` | Creates the database tables and relationships |
| `02_data.sql` | Inserts sample employee and department data |
| `03_queries.sql` | Contains analytical SQL queries |
| `HR_Analytics_SQL_Portfolio_1.sql` | Full project script in one file |
| `README.md` | Project documentation |
| `screenshots/` | Screenshots of code and query results |

---

## Example Analysis

### Department Salary Analytics

This query shows the number of employees, average salary, minimum salary, and maximum salary for each department.

```sql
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
```

### Salary Comparison with Department Average

This query compares each employee's salary with the average salary in their department.

```sql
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
```

---

## Screenshots

### Database Tables Creation

![Create Tables](screenshots/01_create_tables.png)

### Insert Sample Data

![Insert Data](screenshots/02_insert_data.png)

### Data Check Results

![Data Check Results](screenshots/03_data_check_results.png)

### Department Salary Analytics

![Department Salary Analytics](screenshots/04_department_salary_analytics.png)

### Salary vs Department Average

![Salary vs Department Average](screenshots/05_salary_vs_department_average.png)

---

## How to Run the Project

### Option 1: Run the full project script

1. Open SQL Server Management Studio.
2. Open the file `HR_Analytics_SQL_Portfolio_1.sql`.
3. Execute the script.

This file creates the database, creates the tables, inserts sample data, and runs the analytical queries.

### Option 2: Run files step by step

Run the files in this order:

1. `01_schema.sql`
2. `02_data.sql`
3. `03_queries.sql`

---

## Conclusion

This project shows how SQL can be used to create a simple HR database and perform basic employee and salary analysis.

It demonstrates database design, table relationships, data insertion, and analytical queries using T-SQL.
