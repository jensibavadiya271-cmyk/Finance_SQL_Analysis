# Banking & Financial Data Analysis Using SQL

## Project Overview
This project focuses on analyzing banking data using SQL and MySQL 8.0.

The database contains customer information, bank branches, account details, and transaction records. SQL queries are used to analyze account balances, deposits, withdrawals, customer transactions, and financial performance.

## Database Information

**Database Name:** `finance_db`

### Tables

1. **customers** – Stores customer details such as name, city, and age.
2. **branches** – Stores bank branch information.
3. **accounts** – Contains account types, customer IDs, branch IDs, and account balances.
4. **transactions** – Stores deposits, withdrawals, transaction dates, amounts, and transaction status.

## SQL Concepts Used

- Database and Table Creation
- Primary Keys and Foreign Keys
- SELECT and WHERE
- Aggregate Functions (SUM, AVG, COUNT)
- GROUP BY and HAVING
- INNER JOIN
- CASE Statements
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- ROW_NUMBER()
- ORDER BY and LIMIT

## Project Analysis (10 SQL Queries)

1. Find customers whose age is greater than 30.
2. Find all successful transactions.
3. Calculate total deposits and withdrawals separately.
4. Display customer names with account types and balances.
5. Find total successful transaction amounts for each customer.
6. Find the city with the highest total account balance.
7. Find customers who have made more than two successful transactions.
8. Find customers whose account balance is greater than the average account balance.
9. Rank customers based on their account balance using DENSE_RANK().
10. Find each customer's latest successful transaction using ROW_NUMBER().

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL

## How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Open the SQL script file.
4. Execute the database creation and table creation queries.
5. Insert the sample data.
6. Run the analysis queries one by one.

## Key Learning Outcomes

- Understanding relational database design.
- Working with primary and foreign keys.
- Analyzing banking transactions using SQL.
- Applying joins and aggregate functions.
- Using CTEs and subqueries.
- Applying window functions for ranking and latest transaction analysis.

## Author
Data Science Student
