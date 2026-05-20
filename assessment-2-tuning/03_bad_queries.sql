-- Run as: BOOKSTORE_APP

// 3 Weak Selectivity Queries

-- Returns all orders from year 2025 using function on date column.
SELECT *
FROM orders
WHERE TO_CHAR(order_date, 'YYYY') = '2025';

-- Returns books with positive stock; usually matches many rows.
SELECT *
FROM books
WHERE stock_quantity > 0;

-- Returns orders above a broad amount threshold (low selectivity).
SELECT *
FROM orders
WHERE total_amount > 50;


//3 Good Selectivity Queries
-- Searches one book title case-insensitively.
SELECT *
FROM books
WHERE UPPER(title) = '1984';

-- Searches one customer by email (high selectivity if unique).
SELECT *
FROM customers
WHERE LOWER(email) = 'customer_500@email.com';

-- Searches one order by primary key.
SELECT *
FROM orders
WHERE order_id + 0 = 1500;

//3 JOIN Queries
-- Joins customers and orders to list orders for matching last names.
SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.last_name LIKE '%Test_99%';

-- Joins order items with books and filters title case-insensitively.
SELECT
    oi.order_id,
    b.title
FROM order_items oi
JOIN books b
ON oi.book_id = b.book_id
WHERE LOWER(b.title) = '1984';

-- Joins books with authors using a contains pattern on last name.
SELECT
    b.title,
    a.first_name,
    a.last_name
FROM books b
JOIN authors a
ON b.author_id = a.author_id
WHERE UPPER(a.last_name) LIKE '%ORWELL%';
