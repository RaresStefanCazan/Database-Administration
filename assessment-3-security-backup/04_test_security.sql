-- Run as: BOOKSTORE_CUSTOMER / BOOKSTORE_EMPLOYEE / BOOKSTORE_ADMIN
// customer
SELECT * FROM bookstore_app.books;

DELETE FROM bookstore_app.books
WHERE book_id = 1;

//employee
SELECT * FROM bookstore_app.books;

UPDATE bookstore_app.books
SET stock_quantity = stock_quantity + 10
WHERE book_id = 1;

DELETE FROM bookstore_app.books
WHERE book_id = 1;



//admin
SELECT * FROM bookstore_app.books;

UPDATE bookstore_app.books
SET stock_quantity = stock_quantity + 5
WHERE book_id = 1;
