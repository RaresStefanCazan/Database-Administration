-- Run as: BOOKSTORE_APP
INSERT INTO authors (first_name, last_name, birth_date) VALUES ('George', 'Orwell', DATE '1903-06-25');
INSERT INTO authors (first_name, last_name, birth_date) VALUES ('J.K.', 'Rowling', DATE '1965-07-31');
INSERT INTO authors (first_name, last_name, birth_date) VALUES ('J.R.R.', 'Tolkien', DATE '1892-01-03');
INSERT INTO authors (first_name, last_name, birth_date) VALUES ('Agatha', 'Christie', DATE '1890-09-15');

INSERT INTO categories (category_name) VALUES ('Fiction');
INSERT INTO categories (category_name) VALUES ('Fantasy');
INSERT INTO categories (category_name) VALUES ('Mystery');
INSERT INTO categories (category_name) VALUES ('Science Fiction');

INSERT INTO books (title, isbn, price, stock_quantity, publication_date, author_id, category_id)
VALUES ('1984', '9780451524935', 45.99, 100, DATE '1949-06-08', 1, 1);

INSERT INTO books (title, isbn, price, stock_quantity, publication_date, author_id, category_id)
VALUES ('Harry Potter and the Philosopher Stone', '9780747532699', 59.99, 150, DATE '1997-06-26', 2, 2);

INSERT INTO books (title, isbn, price, stock_quantity, publication_date, author_id, category_id)
VALUES ('The Hobbit', '9780261102217', 49.99, 120, DATE '1937-09-21', 3, 2);

INSERT INTO books (title, isbn, price, stock_quantity, publication_date, author_id, category_id)
VALUES ('Murder on the Orient Express', '9780007119318', 39.99, 80, DATE '1934-01-01', 4, 3);

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Alex', 'Popescu', 'alex.popescu@email.com', '0712345678');

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Maria', 'Ionescu', 'maria.ionescu@email.com', '0723456789');

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES (1, SYSDATE, 105.98);

INSERT INTO order_items (order_id, book_id, quantity, unit_price)
VALUES (1, 1, 1, 45.99);

INSERT INTO order_items (order_id, book_id, quantity, unit_price)
VALUES (1, 2, 1, 59.99);

INSERT INTO payments (order_id, payment_method, amount)
VALUES (1, 'CARD', 105.98);

COMMIT;
