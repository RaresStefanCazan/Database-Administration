-- Run as: BOOKSTORE_APP
CREATE OR REPLACE PROCEDURE add_customer (
    p_first_name IN VARCHAR2,
    p_last_name IN VARCHAR2,
    p_email IN VARCHAR2,
    p_phone IN VARCHAR2
)
AS
BEGIN
    INSERT INTO customers (
        first_name,
        last_name,
        email,
        phone
    )
    VALUES (
        p_first_name,
        p_last_name,
        p_email,
        p_phone
    );

    COMMIT;
END;
/
