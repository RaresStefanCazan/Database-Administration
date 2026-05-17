Assessment 3 – Security, Backup and Recovery
Project Overview

The purpose of this assessment is to implement database security, auditing, backup and recovery mechanisms for the Online Bookstore Management System developed in previous assessments.

The implementation includes:

role-based access control
user privilege separation
unified auditing
backup strategy
recovery planning
security testing scenarios
1. Security Model

A role-based security model was implemented using Oracle database roles and users.

The following roles were created:

Role	Purpose
BOOKSTORE_ADMIN_ROLE	Full administrative access
BOOKSTORE_EMPLOYEE_ROLE	Inventory and operational management
BOOKSTORE_CUSTOMER_ROLE	Customer operations
2. Database Users

The following users were created:

User	Assigned Role
BOOKSTORE_ADMIN	BOOKSTORE_ADMIN_ROLE
BOOKSTORE_EMPLOYEE	BOOKSTORE_EMPLOYEE_ROLE
BOOKSTORE_CUSTOMER	BOOKSTORE_CUSTOMER_ROLE

Example user creation:

CREATE USER bookstore_admin
IDENTIFIED BY Admin123;

Role assignment:

GRANT bookstore_admin_role TO bookstore_admin;
3. Privilege Management

Different privileges were granted according to business responsibilities.

Administrator Privileges

The administrator can:

SELECT
INSERT
UPDATE
DELETE

on application tables.

Example:

GRANT SELECT, INSERT, UPDATE, DELETE
ON books
TO bookstore_admin_role;
Employee Privileges

Employees can:

read inventory
update inventory data

Employees are NOT allowed to delete data.

Customer Privileges

Customers can:

view books
place orders

Customers are NOT allowed to:

modify inventory
delete records
4. Security Testing

Security testing was performed using multiple database users.

Customer Testing

The following operation was tested:

DELETE FROM bookstore_app.books
WHERE book_id = 1;

Oracle correctly denied access:

missing DELETE privilege

This demonstrates successful privilege restriction.

Employee Testing

Employees were able to:

SELECT data
UPDATE inventory

but DELETE operations were denied.

Administrator Testing

Administrators successfully performed:

SELECT
UPDATE

operations with elevated privileges.

5. Unified Auditing

Oracle 23c Unified Auditing was implemented.

Audit policies were created for:

BOOKS table
ORDERS table

Example policy:

CREATE AUDIT POLICY bookstore_books_policy
ACTIONS
    SELECT ON bookstore_app.books,
    INSERT ON bookstore_app.books,
    UPDATE ON bookstore_app.books,
    DELETE ON bookstore_app.books;

Audit activation:

AUDIT POLICY bookstore_books_policy;
6. Audit Trail Verification

Audit information was successfully recorded in:

UNIFIED_AUDIT_TRAIL

Example verification query:

SELECT
    event_timestamp,
    dbusername,
    action_name,
    object_schema,
    object_name
FROM unified_audit_trail
WHERE object_schema = 'BOOKSTORE_APP'
ORDER BY event_timestamp DESC;

The audit trail recorded:

SELECT operations
UPDATE operations
DELETE attempts
usernames
timestamps
7. Backup Strategy

The database backup strategy was designed using Oracle RMAN concepts.

Recovery Objectives
Objective	Value
RPO	15 minutes
RTO	1 hour
Backup Types
Full Backup

Performed weekly.

Incremental Backup

Performed daily.

Archive Log Backup

Performed every 15 minutes.

Backup Storage

Backups are stored:

locally
on secondary storage
optionally in cloud environments
8. Recovery Scenario

A database crash scenario was analyzed.

Simulated Failure

Possible failures include:

accidental data corruption
hardware failure
service interruption
Recovery Steps
Stop database instance
Restore latest backup
Apply archive logs
Recover committed transactions
Restart database
Validate application data
Example Recovery Commands
RESTORE DATABASE;
RECOVER DATABASE;
ALTER DATABASE OPEN;
9. Results

The assessment successfully demonstrated:

role-based security
privilege management
unified auditing
audit trail verification
backup planning
recovery planning

The solution reflects enterprise Oracle database administration concepts.

10. Conclusion

The Online Bookstore database now includes:

secure access control
auditing mechanisms
operational security
backup and recovery planning

The implemented solution provides:

data protection
accountability
disaster recovery readiness
secure database administration practices