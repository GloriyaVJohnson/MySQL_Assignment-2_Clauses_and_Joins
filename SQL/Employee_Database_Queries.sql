
-- =====================================================
-- MySQL Assignment 2: Querying Data
-- Project: Employee Database
-- Author: Gloriya V. Johnson
-- Database: employee
-- =====================================================

USE employee;


-- =====================================================
-- QUESTION 1: DISTINCT
-- Retrieve unique salary values from employees.
-- =====================================================

SELECT DISTINCT salary
FROM employees
ORDER BY salary;


-- =====================================================
-- QUESTION 2: COLUMN ALIASES
-- Display age and salary with column aliases.
-- =====================================================

SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM employees;


-- =====================================================
-- QUESTION 3: WHERE CLAUSE AND UPDATE
-- A. Find employees earning more than 50000
--    and hired before 1 January 2016.
-- =====================================================

SELECT *
FROM employees
WHERE salary > 50000
AND hire_date < '2016-01-01';


-- B. Update the missing designation to Data Scientist.

UPDATE employees
SET designation = 'Data Scientist'
WHERE employee_id = 5004
AND designation IS NULL;


-- Verify the updated designation.

SELECT employee_id, employee_name, designation
FROM employees
WHERE designation = 'Data Scientist'
ORDER BY employee_id;


-- =====================================================
-- QUESTION 4: ORDER BY
-- Sort by department ID ascending and salary descending.
-- =====================================================

SELECT *
FROM employees
ORDER BY
    department_id ASC,
    salary DESC;


-- =====================================================
-- QUESTION 5: LIMIT
-- Retrieve the first five employees hired in 2018.
-- =====================================================

SELECT *
FROM employees
WHERE hire_date >= '2018-01-01'
AND hire_date < '2019-01-01'
ORDER BY hire_date ASC
LIMIT 5;


-- =====================================================
-- QUESTION 6: AGGREGATE FUNCTIONS
-- A. Calculate the total salary in Finance.
-- =====================================================

SELECT
    SUM(e.salary) AS Total_Finance_Salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';


-- B. Find the minimum employee age.

SELECT
    MIN(age) AS Minimum_Employee_Age
FROM employees;


-- =====================================================
-- QUESTION 7: GROUP BY
-- A. Find the maximum salary for each location.
-- =====================================================

SELECT
    l.location,
    MAX(e.salary) AS Maximum_Salary
FROM employees e
INNER JOIN location l
    ON e.location_id = l.location_id
GROUP BY l.location;


-- B. Calculate average salary for each designation
--    containing the word 'Analyst'.

SELECT
    designation,
    AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation
ORDER BY designation;


-- =====================================================
-- QUESTION 8: HAVING
-- A. Find departments with fewer than 3 employees.
-- =====================================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3
ORDER BY d.department_id;


-- B. Find locations where female employees have
--    an average age below 30.

SELECT
    l.location,
    AVG(e.age) AS Average_Age
FROM employees e
INNER JOIN location l
    ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location
HAVING AVG(e.age) < 30
ORDER BY l.location;


-- =====================================================
-- QUESTION 9: INNER JOIN
-- Display employee names, designations and
-- department names for assigned employees.
-- =====================================================

SELECT
    e.employee_name,
    e.designation,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;


-- =====================================================
-- QUESTION 10: LEFT JOIN
-- Display all departments and their employee counts,
-- including departments with zero employees.
-- =====================================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;


-- =====================================================
-- QUESTION 11: RIGHT JOIN
-- Display all locations and their assigned employees.
-- Locations without employees will show NULL.
-- =====================================================

SELECT
    l.location,
    e.employee_name
FROM employees e
RIGHT JOIN location l
    ON e.location_id = l.location_id
ORDER BY l.location_id, e.employee_name;


-- =====================================================
-- END OF MYSQL ASSIGNMENT 2
-- =====================================================
