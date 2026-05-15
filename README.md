# E-Commerce Sales and Product Analysis Using SQL 🛒

## Objective
The objective of this project is to design and analyze an e-commerce database using SQL. The project focuses on product and sales data management while demonstrating SQL concepts such as filtering, joins, aggregate functions, grouping, ranking, and relational database operations.

---

## Project Description
This project contains two main tables:

1. Product
2. Sales

The database is designed to manage product details and track sales transactions. Various SQL queries are implemented to perform data analysis, filtering, ranking, joins, and summary statistics.

---

## Database Schema

### Product Table
Stores information about products available in the e-commerce system.

| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| product_id | INT | PRIMARY KEY |
| product_name | VARCHAR(100) | NOT NULL |
| price | DECIMAL(10,2) | CHECK(price > 0) |

---

### Sales Table
Stores sales transaction details.

| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| sale_id | INT | PRIMARY KEY |
| product_id | INT | FOREIGN KEY |
| quantity | INT | CHECK(quantity > 0) |
| sale_amount | DECIMAL(10,2) | CHECK(sale_amount > 0) |

---

## Features
- Relational database design
- Primary and foreign key implementation
- Data insertion and retrieval
- Filtering using WHERE clause
- DISTINCT keyword usage
- Logical operators (AND, OR, NOT)
- NULL handling
- Pattern matching using LIKE
- IN and BETWEEN operators
- Aggregate functions
- GROUP BY and HAVING
- ORDER BY and LIMIT
- Window functions using RANK()
- INNER JOIN, LEFT JOIN, RIGHT JOIN, and CROSS JOIN
- Calculated columns and expressions

---

## SQL Concepts Covered
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT Statement
- DISTINCT
- WHERE Clause
- ORDER BY
- LIMIT
- Aggregate Functions
- GROUP BY
- HAVING
- Window Functions
- JOIN Operations
- FOREIGN KEY Constraints
- Pattern Matching
- Conditional Filtering

---

## Queries Implemented

### Basic Retrieval Queries
- Display all products and sales records
- Retrieve distinct product names and quantities
- Display selected columns with aliases

### Filtering Queries
- Products with price greater than or less than specific values
- Sales records based on quantity conditions
- NULL and NOT NULL checks
- IN and NOT IN operations
- BETWEEN and NOT BETWEEN conditions

### Pattern Matching Queries
- Product names starting with specific letters
- Product names ending with specific letters
- Product names containing specific words

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### GROUP BY & HAVING
- Calculate total sales by product
- Filter grouped results using HAVING clause

### Window Functions
- Rank products based on price using RANK()

### Join Operations
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN

---

## Sample Analytical Questions Solved

1. Find the top 3 highest-priced products.
2. Calculate total sales amount.
3. Find average sale amount.
4. Identify highest and lowest sales.
5. Rank products based on product price.
6. Display products with sales amount greater than ₹20,000.
7. Analyze product sales using joins and grouping.

---

## Learning Outcomes
By completing this project, you will learn:
- How to design relational databases
- How to use SQL for data analysis
- How to perform joins between related tables
- How aggregate functions summarize data
- How window functions work in SQL
- How to apply filtering and pattern matching
- How to analyze business-related sales data

---

## Conclusion
This project provides practical experience in SQL database management and data analysis for e-commerce systems. It demonstrates essential SQL operations and analytical techniques commonly used in real-world business and sales analysis scenarios.

---
