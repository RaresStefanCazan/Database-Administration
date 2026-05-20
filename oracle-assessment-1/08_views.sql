-- Run as: BOOKSTORE_APP
CREATE OR REPLACE VIEW vw_book_inventory AS
SELECT
    b.book_id,
    b.title,
    a.first_name || ' ' || a.last_name AS author_name,
    c.category_name,
    b.price,
    b.stock_quantity
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id;

CREATE OR REPLACE VIEW vw_customer_orders AS
SELECT
    o.order_id,
    cu.first_name,
    cu.last_name,
    o.order_date,
    o.total_amount
FROM orders o
JOIN customers cu ON o.customer_id = cu.customer_id;
