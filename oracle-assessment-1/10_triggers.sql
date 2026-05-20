-- Run as: BOOKSTORE_APP
CREATE OR REPLACE TRIGGER trg_reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE books
    SET stock_quantity = stock_quantity - :NEW.quantity
    WHERE book_id = :NEW.book_id;
END;
/
