-- Run as: SYSTEM
CREATE AUDIT POLICY bookstore_books_policy
ACTIONS
    SELECT ON bookstore_app.books,
    INSERT ON bookstore_app.books,
    UPDATE ON bookstore_app.books,
    DELETE ON bookstore_app.books;

AUDIT POLICY bookstore_books_policy;

CREATE AUDIT POLICY bookstore_orders_policy
ACTIONS
    SELECT ON bookstore_app.orders,
    INSERT ON bookstore_app.orders,
    UPDATE ON bookstore_app.orders,
    DELETE ON bookstore_app.orders;

AUDIT POLICY bookstore_orders_policy;


SELECT * FROM bookstore_app.books;

INSERT INTO bookstore_app.orders (
    customer_id,
    order_date,
    total_amount
)
VALUES (
    1,
    SYSDATE,
    150
);


SELECT
    event_timestamp,
    dbusername,
    action_name,
    object_schema,
    object_name
FROM unified_audit_trail
WHERE object_schema = 'BOOKSTORE_APP'
ORDER BY event_timestamp DESC;
