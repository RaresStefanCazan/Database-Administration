-- Run as: SYSTEM
CREATE USER bookstore_app
IDENTIFIED BY Bookstore123
DEFAULT TABLESPACE bookstore_data
TEMPORARY TABLESPACE temp
QUOTA UNLIMITED ON bookstore_data
QUOTA UNLIMITED ON bookstore_index;

GRANT CONNECT TO bookstore_app;
GRANT RESOURCE TO bookstore_app;
GRANT CREATE SESSION TO bookstore_app;
GRANT CREATE TABLE TO bookstore_app;
GRANT CREATE VIEW TO bookstore_app;
GRANT CREATE SEQUENCE TO bookstore_app;
GRANT CREATE PROCEDURE TO bookstore_app;
GRANT CREATE TRIGGER TO bookstore_app;
