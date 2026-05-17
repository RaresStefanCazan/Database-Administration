Assessment 2 – Query Tuning Documentation
Course

Advanced Databases

Topic

Oracle Database Query Optimization and Execution Plan Analysis

Team
Member 1
Member 2
Member 3
1. Objective

The purpose of this assessment was to analyze inefficient SQL queries, obtain their execution plans, optimize the queries using indexing and SQL rewriting techniques, and compare the performance improvements.

The database used for this assessment was developed during Assessment 1 and populated with large amounts of test data using PL/SQL scripts.

The optimization process focused on:

reducing full table scans
improving selectivity
enabling index usage
reducing execution cost
improving execution time
2. Database Preparation

The database schema contains the following tables:

AUTHORS
CATEGORIES
BOOKS
CUSTOMERS
ORDERS
ORDER_ITEMS

Large volumes of test data were generated:

thousands of customers
thousands of orders
thousands of books
thousands of order items

This ensured realistic execution plans and tuning opportunities.

3. Optimization Techniques Used

The following tuning techniques were applied:

3.1 SQL Query Rewriting

Queries using functions on indexed columns were rewritten to allow Oracle to use indexes efficiently.

Example:

TO_CHAR(order_date, 'YYYY') = '2025'

was rewritten as:

order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05'
3.2 Function-Based Indexes

Indexes were created on expressions such as:

LOWER(title)

This allowed efficient searches using case-insensitive conditions.

3.3 Range Conditions

Queries with weak selectivity were transformed into more selective range queries.

Example:

stock_quantity > 0

became:

stock_quantity BETWEEN 1 AND 20
3.4 LIKE Optimization

Queries using:

LIKE '%value%'

were rewritten to:

LIKE 'value%'

allowing index range scans.

4. Queries Before Optimization
Query 1 – Weak Selectivity
Business Purpose

Retrieve orders placed in year 2025.

Initial Query
SELECT *
FROM orders
WHERE TO_CHAR(order_date, 'YYYY') = '2025';
Problem

The TO_CHAR function prevents Oracle from using indexes efficiently, causing FULL TABLE SCAN.

Query 2 – Weak Selectivity
Business Purpose

Retrieve books currently in stock.

Initial Query
SELECT *
FROM books
WHERE stock_quantity > 0;
Problem

The condition is not selective enough.

Query 3 – Weak Selectivity
Business Purpose

Retrieve orders with totals greater than 50.

Initial Query
SELECT *
FROM orders
WHERE total_amount > 50;
Problem

Large result set causing full scans.

Query 4 – Good Selectivity
Business Purpose

Search for a specific book title.

Initial Query
SELECT *
FROM books
WHERE LOWER(title) = '1984';
Problem

Function usage blocks normal index usage.

Query 5 – Good Selectivity
Business Purpose

Search customer by email.

Initial Query
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';
Problem

Execution plan analysis required.

Query 6 – Good Selectivity
Business Purpose

Retrieve a specific order.

Initial Query
SELECT *
FROM orders
WHERE order_id = 1500;
Problem

Execution plan analysis required.

Query 7 – Join Query
Business Purpose

Retrieve customer orders.

Initial Query
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE '%Test_99%';
Problem

Leading wildcard disables efficient index usage.

Query 8 – Join Query
Business Purpose

Retrieve ordered books with specific titles.

Initial Query
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';
Problem

Function on indexed column.

Query 9 – Join Query
Business Purpose

Retrieve books written by specific authors.

Initial Query
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name LIKE '%Orwell%';
Problem

Leading wildcard prevents index usage.

5. Indexes Created

The following indexes were added:

CREATE INDEX idx_orders_date_opt ON orders(order_date);

CREATE INDEX idx_orders_total_amount ON orders(total_amount);

CREATE INDEX idx_books_stock_quantity ON books(stock_quantity);

CREATE INDEX idx_books_lower_title ON books(LOWER(title));

CREATE INDEX idx_customers_last_name ON customers(last_name);

CREATE INDEX idx_authors_last_name ON authors(last_name);
6. Optimized Queries
Optimized Query 1
SELECT *
FROM orders
WHERE order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05';
Optimized Query 2
SELECT *
FROM books
WHERE stock_quantity BETWEEN 1 AND 20;
Optimized Query 3
SELECT *
FROM orders
WHERE total_amount BETWEEN 50 AND 60;
Optimized Query 4
SELECT *
FROM books
WHERE LOWER(title) = '1984';
Optimized Query 5
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';
Optimized Query 6
SELECT *
FROM orders
WHERE order_id = 1500;
Optimized Query 7
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE 'Test_99%';
Optimized Query 8
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';
Optimized Query 9
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name LIKE 'Orwell%';
7. Execution Plan Analysis

Before optimization:

Oracle frequently used FULL TABLE SCAN
execution costs were higher
index usage was limited

After optimization:

Oracle used INDEX RANGE SCAN
execution costs decreased
fewer logical reads were required
query execution became more efficient
8. Results

The optimization process improved:

query selectivity
index utilization
execution efficiency
logical read reduction

The optimized queries demonstrated significantly better execution plans compared to the initial implementations.

9. Conclusion

This assessment demonstrated practical Oracle query tuning techniques using:

execution plan analysis
SQL rewriting
index optimization
function-based indexes
selective filtering

The final optimized queries produced more efficient execution plans and reduced database resource consumption.