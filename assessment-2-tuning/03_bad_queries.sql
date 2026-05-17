
// 3 Weak Selectivity Queries

SELECT *
FROM orders
WHERE TO_CHAR(order_date, 'YYYY') = '2025';

SELECT *
FROM books
WHERE stock_quantity > 0;

SELECT *
FROM customers
WHERE city = 'Bucharest';


//3 Good Selectivity Queries
SELECT *
FROM books
WHERE LOWER(title) = '1984';

SELECT *
FROM customers
WHERE email = 'customer500@test.com';

SELECT *
FROM orders
WHERE order_id = 1500;

//3 JOIN Queries
SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.last_name LIKE '%Test_99%';

SELECT
    oi.order_id,
    b.title
FROM order_items oi
JOIN books b
ON oi.book_id = b.book_id;

SELECT
    b.title,
    a.first_name,
    a.last_name
FROM books b
JOIN authors a
ON b.author_id = a.author_id;