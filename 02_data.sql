/*
HR Analytics SQL Portfolio Project
Step 2: Insert sample data
*/

USE Portfolio_HR;
GO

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
