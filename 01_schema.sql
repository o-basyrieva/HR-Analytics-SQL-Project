/*
HR Analytics SQL Portfolio Project
Database: Portfolio_HR
SQL dialect: T-SQL / Microsoft SQL Server

This script creates the database and tables for a small HR analytics project.
*/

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
