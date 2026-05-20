-- Run as: BOOKSTORE_APP
SELECT title, stock_quantity
FROM books
WHERE book_id = 1;

INSERT INTO order_items (
    order_id,
    book_id,
    quantity,
    unit_price
)
VALUES (
    1,
    1,
    2,
    45.99
);

COMMIT;

SELECT title, stock_quantity
FROM books
WHERE book_id = 1;
