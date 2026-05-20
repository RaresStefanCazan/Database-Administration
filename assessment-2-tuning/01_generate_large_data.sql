-- Run as: BOOKSTORE_APP
BEGIN
    FOR i IN 1..10000 LOOP
        INSERT INTO customers (first_name, last_name, email, phone)
        VALUES (
            'Customer_' || i,
            'Test_' || i,
            'customer_' || i || '@email.com',
            '0700000000'
        );
    END LOOP;

    COMMIT;
END;
/

BEGIN
    FOR i IN 1..100000 LOOP
        INSERT INTO orders (customer_id, order_date, total_amount)
        VALUES (
            MOD(i, 10000) + 1,
            SYSDATE - MOD(i, 365),
            MOD(i, 500) + 50
        );
    END LOOP;

    COMMIT;
END;
/

BEGIN
    FOR i IN 1..100000 LOOP
        INSERT INTO order_items (order_id, book_id, quantity, unit_price)
        VALUES (
            i,
            MOD(i, 4) + 1,
            MOD(i, 5) + 1,
            MOD(i, 100) + 20
        );
    END LOOP;

    COMMIT;
END;
/
