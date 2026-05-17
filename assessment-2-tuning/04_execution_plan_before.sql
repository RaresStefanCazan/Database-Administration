-- Query 1 - Weak selectivity
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE TO_CHAR(order_date, 'YYYY') = '2025';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 2 - Weak selectivity
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE stock_quantity > 0;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 3 - Weak selectivity
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE total_amount > 50;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 4 - Good selectivity
EXPLAIN PLAN FOR
SELECT *
FROM books
WHERE LOWER(title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 5 - Good selectivity
EXPLAIN PLAN FOR
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 6 - Good selectivity
EXPLAIN PLAN FOR
SELECT *
FROM orders
WHERE order_id = 1500;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 7 - Join
EXPLAIN PLAN FOR
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE '%Test_99%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 8 - Join
EXPLAIN PLAN FOR
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Query 9 - Join
EXPLAIN PLAN FOR
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name LIKE '%Orwell%';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);