-- Query 1 - Weak selectivity
-- Run as: BOOKSTORE_APP
-- Shows plan for year filter using TO_CHAR on order_date.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE TO_CHAR(order_date, 'YYYY') = '2025';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 2 - Weak selectivity
-- Shows plan for broad stock filter that may return many books.
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE stock_quantity > 0;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 3 - Weak selectivity
-- Shows plan for broad amount filter on orders.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE total_amount > 50;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 4 - Good selectivity
-- Shows plan for case-insensitive title lookup.
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE UPPER(title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 5 - Good selectivity
-- Shows plan for customer lookup by email.
EXPLAIN PLAN FOR
SELECT *
FROM customers
WHERE LOWER(email) = 'customer_500@email.com';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 6 - Good selectivity
-- Shows plan for order lookup by primary key.
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_id + 0 = 1500;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 7 - Join
-- Shows plan for customer-orders join filtered by last name pattern.
EXPLAIN PLAN FOR
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE '%Test_99%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 8 - Join
-- Shows plan for order_items-books join filtered by title.
EXPLAIN PLAN FOR
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 9 - Join
-- Shows plan for books-authors join filtered by author last name.
EXPLAIN PLAN FOR
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE UPPER(a.last_name) LIKE '%ORWELL%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
