-- Optimized Query 1
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 2
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE stock_quantity BETWEEN 1 AND 20;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 3
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE total_amount BETWEEN 50 AND 60;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 4
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE LOWER(title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 5
EXPLAIN PLAN FOR
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 6
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_id = 1500;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 7
EXPLAIN PLAN FOR
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE 'Test_99%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 8
EXPLAIN PLAN FOR
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Optimized Query 9
EXPLAIN PLAN FOR
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name LIKE 'Orwell%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);