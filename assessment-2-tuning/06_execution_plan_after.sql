-- Optimized Query 1
-- Run as: BOOKSTORE_APP
-- Shows plan after rewriting year filter to date range.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 2
-- Shows plan after narrowing stock interval filter.
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE stock_quantity BETWEEN 1 AND 20;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 3
-- Shows plan after narrowing total amount interval filter.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE total_amount BETWEEN 50 AND 60;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 4
-- Shows plan for case-insensitive title lookup with function-based index.
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE title = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 5
-- Shows plan for customer lookup by email.
EXPLAIN PLAN FOR
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 6
-- Shows plan for primary key lookup on orders.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_id = 1500;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 7
-- Shows plan for customer-orders join using prefix LIKE filter.
EXPLAIN PLAN FOR
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE 'Test_99%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 8
-- Shows plan for order_items-books join filtered by title.
EXPLAIN PLAN FOR
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 9
-- Shows plan for books-authors join filtered by author name.
EXPLAIN PLAN FOR
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name = 'Orwell';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
