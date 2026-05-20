-- Run as: BOOKSTORE_APP
GRANT SELECT, INSERT, UPDATE, DELETE
ON books
TO bookstore_admin_role;

GRANT SELECT, INSERT, UPDATE
ON books
TO bookstore_employee_role;

GRANT SELECT
ON books
TO bookstore_customer_role;

GRANT SELECT
ON categories
TO bookstore_customer_role;

GRANT SELECT, INSERT
ON orders
TO bookstore_customer_role;

GRANT SELECT, INSERT
ON order_items
TO bookstore_customer_role;
