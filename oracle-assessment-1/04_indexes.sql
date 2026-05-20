-- Run as: BOOKSTORE_APP
CREATE INDEX idx_books_author
ON books(author_id)
TABLESPACE bookstore_index;

CREATE INDEX idx_books_category
ON books(category_id)
TABLESPACE bookstore_index;

CREATE INDEX idx_books_title
ON books(title)
TABLESPACE bookstore_index;


CREATE INDEX idx_orders_customer
ON orders(customer_id)
TABLESPACE bookstore_index;

CREATE INDEX idx_orders_date
ON orders(order_date)
TABLESPACE bookstore_index;

CREATE INDEX idx_order_items_order
ON order_items(order_id)
TABLESPACE bookstore_index;

CREATE INDEX idx_order_items_book
ON order_items(book_id)
TABLESPACE bookstore_index;

CREATE INDEX idx_payments_order
ON payments(order_id)
TABLESPACE bookstore_index;
