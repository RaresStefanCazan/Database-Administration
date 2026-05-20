-- Run as: SYSTEM
CREATE ROLE bookstore_admin_role;
CREATE ROLE bookstore_employee_role;
CREATE ROLE bookstore_customer_role;

GRANT CREATE SESSION TO bookstore_admin_role;
GRANT CREATE SESSION TO bookstore_employee_role;
GRANT CREATE SESSION TO bookstore_customer_role;

CREATE USER bookstore_admin
IDENTIFIED BY Admin123;

CREATE USER bookstore_employee
IDENTIFIED BY Employee123;

CREATE USER bookstore_customer
IDENTIFIED BY Customer123;

GRANT bookstore_admin_role TO bookstore_admin;
GRANT bookstore_employee_role TO bookstore_employee;
GRANT bookstore_customer_role TO bookstore_customer;
