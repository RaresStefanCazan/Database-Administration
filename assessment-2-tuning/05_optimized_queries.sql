-- Safe index creation

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_orders_date_opt ON orders(order_date) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_orders_total_amount ON orders(total_amount) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_books_stock_quantity ON books(stock_quantity) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_books_lower_title ON books(LOWER(title)) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_customers_last_name ON customers(last_name) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'CREATE INDEX idx_authors_last_name ON authors(last_name) TABLESPACE bookstore_index';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE NOT IN (-955, -1408) THEN RAISE; END IF;
END;
/


-- Optimized Query 1
SELECT *
FROM orders
WHERE order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05';


-- Optimized Query 2
SELECT *
FROM books
WHERE stock_quantity BETWEEN 1 AND 20;


-- Optimized Query 3
SELECT *
FROM orders
WHERE total_amount BETWEEN 50 AND 60;


-- Optimized Query 4
SELECT *
FROM books
WHERE LOWER(title) = '1984';


-- Optimized Query 5
SELECT *
FROM customers
WHERE email = 'customer_500@email.com';


-- Optimized Query 6
SELECT *
FROM orders
WHERE order_id = 1500;


-- Optimized Query 7
SELECT c.first_name, c.last_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.last_name LIKE 'Test_99%';


-- Optimized Query 8
SELECT oi.order_id, b.title
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';


-- Optimized Query 9
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.last_name LIKE 'Orwell%';