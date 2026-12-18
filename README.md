# MySQL Employee Database Queries

## Project Overview

This project demonstrates the practical implementation of SQL queries using MySQL. It focuses on retrieving, filtering, sorting, grouping, and analysing employee data using various SQL commands and operations.

The assignment covers fundamental SQL concepts, aggregate functions, conditional filtering, and table relationships using JOIN operations.

## Project Objectives

- Retrieve and analyse employee information.
- Apply filtering and sorting conditions.
- Perform data updates.
- Calculate aggregate values.
- Group records and filter grouped results.
- Retrieve related information from multiple tables using JOIN operations.

## Database Structure

**Database Name:** `employee`

The database consists of three tables:

| Table | Description |
|---|---|
| `employees` | Stores employee details, including age, gender, designation, salary and department/location references. |
| `departments` | Stores department information. |
| `location` | Stores office location information. |

**Dataset:**
- 13 departments
- 4 locations
- 30 employee records

## SQL Concepts Covered

| No. | SQL Concept | Implementation |
|---|---|---|
| 1 | DISTINCT | Retrieve unique salary values. |
| 2 | Column Aliases | Rename selected columns. |
| 3 | WHERE and UPDATE | Filter employee records and update missing designations. |
| 4 | ORDER BY | Sort records using multiple columns. |
| 5 | LIMIT | Retrieve the first five employees hired in 2018. |
| 6 | Aggregate Functions | Calculate SUM and MIN values. |
| 7 | GROUP BY | Calculate maximum and average salaries. |
| 8 | HAVING | Filter grouped results based on conditions. |
| 9 | INNER JOIN | Retrieve matching employee and department records. |
| 10 | LEFT JOIN | Retrieve all departments with employee counts. |
| 11 | RIGHT JOIN | Retrieve all locations and their assigned employees. |

## Repository Structure

```text
MySQL-Employee-Database-Queries/
│
├── README.md
├── MySQL_Assignment_2_Instructions.pdf
│
├── SQL/
│   ├── Employee_Data.sql
│   └── Employee_Database_Queries.sql
│
└── Screenshots/
    ├── MySQL_Assignment2_01.png
    ├── MySQL_Assignment2_02.png
    ├── MySQL_Assignment2_03.png
    ├── MySQL_Assignment2_04.png
    ├── MySQL_Assignment2_05.png
    ├── MySQL_Assignment2_06.png
    ├── MySQL_Assignment2_07.png
    ├── MySQL_Assignment2_08.png
    └── MySQL_Assignment2_09.png
```

## Execution Instructions

1. Install and open MySQL Server and MySQL Workbench.
2. Ensure that the database and tables created in Assignment 1 are available.
3. Execute `Employee_Data.sql` to insert the department, location and employee records.
4. Execute `Employee_Database_Queries.sql` to perform the assignment queries.
5. Review the query outputs in MySQL Workbench.

**Note:** The employee data insertion script assumes that the database and required tables have already been created using the previous assignment. Execute the data insertion script only once on a fresh dataset to avoid duplicate records.

## Screenshots and Results

The `Screenshots` folder contains nine organised images documenting the database setup, data verification, SQL query execution and results.

## Assignment Instructions

The original university assignment requirements are available in:

`MySQL_Assignment_2_Instructions.pdf`

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub

## Author

**Gloriya V. Johnson**

AI-Driven Data Analytics Learner

---

*This project was completed as part of a practical SQL assignment focused on querying and analysing relational database records.*
