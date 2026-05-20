-- Run as: BOOKSTORE_APP
SELECT b.title, a.first_name, a.last_name, c.category_name, b.price
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id;

SELECT o.order_id, cu.first_name, cu.last_name, o.order_date, o.total_amount
FROM orders o
JOIN customers cu ON o.customer_id = cu.customer_id;

SELECT o.order_id, b.title, oi.quantity, oi.unit_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN books b ON oi.book_id = b.book_id;
