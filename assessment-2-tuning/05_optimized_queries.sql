-- Run as: BOOKSTORE_APP
-- Safe index creation

-- Creates index for date range filters on orders.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_orders_date_opt ON orders(order_date) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

-- Creates index for filters on order total amount.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_orders_total_amount ON orders(total_amount) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

-- Creates index for stock quantity filters on books.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_books_stock_quantity ON books(stock_quantity) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

-- Creates function-based index for case-insensitive title search.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_books_lower_title ON books(LOWER(title)) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

-- Creates index for last-name filters on customers.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_customers_last_name ON customers(last_name) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

-- Creates index for last-name filters on authors.
BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_authors_last_name ON authors(last_name) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/


-- Optimized Query 1
-- Optimized by replacing TO_CHAR(order_date,'YYYY') with a date range.
-- Why: removes function on indexed column and allows efficient index access.
SELECT *
FROM orders
WHERE order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05';


-- Optimized Query 2
-- Optimized by changing broad filter (> 0) to a narrower interval (BETWEEN 1 AND 20).
-- Why: improves selectivity so fewer rows are scanned.
SELECT *
FROM books
WHERE stock_quantity BETWEEN 1 AND 20;


-- Optimized Query 3
-- Optimized by changing broad filter (> 50) to a narrower interval (BETWEEN 50 AND 60).
-- Why: reduces result set size and query cost.
SELECT *
FROM orders
WHERE total_amount BETWEEN 50 AND 60;


-- Optimized Query 4
-- Optimized by replacing UPPER(title) with direct equality on title.
-- Why: avoids function on column and enables normal index usage.
SELECT *
FROM books
WHERE title = '1984';


-- Optimized Query 5
-- Optimized by replacing LOWER(email) with direct equality on email.
-- Why: avoids function on column and allows efficient lookup.
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';


-- Optimized Query 6
-- Optimized by replacing expression (order_id + 0) with direct PK equality.
-- Why: keeps predicate sargable and enables primary key index access.
SELECT *
FROM orders
WHERE order_id = 1500;


-- Optimized Query 7
-- Optimized by changing LIKE '%Test_99%' to LIKE 'Test_99%'.
-- Why: prefix pattern can use index on last_name; leading wildcard usually cannot.
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE 'Test_99%';


-- Optimized Query 8
-- Optimized by adding selective filter LOWER(b.title) = '1984' in the join query.
-- Why: reduces joined rows earlier; function-based index supports this predicate.
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';


-- Optimized Query 9
-- Optimized by removing UPPER + leading wildcard and using exact equality.
-- Why: exact match on indexed column is highly selective and index-friendly.
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name = 'Orwell';
