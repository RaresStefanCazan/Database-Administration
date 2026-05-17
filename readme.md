# Oracle Database Project – Complete Setup and Usage Guide

## Project Overview

This project contains three Oracle Database assessments implemented using Oracle Database 23c Free Edition running inside Docker.

The project simulates an Online Bookstore Management System and demonstrates:

* physical schema implementation
* query tuning and optimization
* database security
* auditing
* backup and recovery concepts

The project was developed using:

* Docker Desktop
* Oracle Database 23c Free Edition
* VS Code
* Oracle SQL Developer Extension for VS Code

---

# Project Structure

```text
oracle_project/
│
├── assessment-1-physical-schema/
├── assessment-2-tuning/
├── assessment-3-security-backup/
│
├── documentation/
│   ├── Assessment1_Physical_Schema.pdf
│   ├── Assessment2_Query_Tuning.pdf
│   └── Assessment3_Security_Backup_Recovery.pdf
│
├── screenshots/
│
└── README.md
```

---

# Technologies Used

| Technology                     | Purpose                        |
| ------------------------------ | ------------------------------ |
| Docker Desktop                 | Container platform             |
| Oracle Database 23c Free       | Database server                |
| VS Code                        | SQL development environment    |
| Oracle SQL Developer Extension | Oracle integration for VS Code |

---

# Initial Setup

## 1. Install Docker Desktop

Install Docker Desktop for Windows.

Verify installation:

```powershell
docker --version
```

---

## 2. Start Oracle Database Container

Run:

```powershell
docker run -d --name oracle-free -p 1521:1521 -e ORACLE_PASSWORD=Oracle123 gvenzl/oracle-free
```

Check container:

```powershell
docker ps
```

Wait until Oracle finishes initialization.

Verify:

```powershell
docker logs oracle-free
```

Look for:

```text
DATABASE IS READY TO USE
```

---

## 3. Install VS Code Extension

Install:

```text
Oracle SQL Developer Extension for VS Code
```

---

## 4. Create Oracle Connection

### SYSTEM Connection

| Property     | Value     |
| ------------ | --------- |
| Host         | localhost |
| Port         | 1521      |
| Service Name | FREEPDB1  |
| Username     | system    |
| Password     | Oracle123 |

---

# Assessment 1 – Physical Schema

## Goal

The purpose of Assessment 1 is to implement the physical database schema for the Online Bookstore Management System.

The assessment demonstrates:

* tablespaces
* schema creation
* physical storage management
* primary keys
* foreign keys
* indexes
* constraints
* views
* procedures
* triggers

---

# Assessment 1 Files

| File                          | Purpose                  |
| ----------------------------- | ------------------------ |
| 01_tablespaces.sql            | Create tablespaces       |
| 02_users.sql                  | Create schema user       |
| 03_schema_objects.sql         | Create tables            |
| 04_indexes.sql                | Create indexes           |
| 05_verify_physical_schema.sql | Verify tablespaces       |
| 06_test_data.sql              | Insert sample data       |
| 07_test_queries.sql           | Execute test queries     |
| 08_views.sql                  | Create views             |
| 09_procedures.sql             | Create stored procedures |
| 10_triggers.sql               | Create triggers          |
| 11_trigger_test.sql           | Trigger testing          |

---

# Assessment 1 Execution Order

## Run as SYSTEM

```text
01_tablespaces.sql
02_users.sql
```

---

## Run as BOOKSTORE_APP

```text
03_schema_objects.sql
04_indexes.sql
05_verify_physical_schema.sql
06_test_data.sql
07_test_queries.sql
08_views.sql
09_procedures.sql
10_triggers.sql
11_trigger_test.sql
```

---

# Important Concepts to Explain to the Professor

## Tablespaces

Two tablespaces were created:

### BOOKSTORE_DATA

Stores:

* tables
* business data

### BOOKSTORE_INDEX

Stores:

* indexes

Benefits:

* physical storage separation
* better organization
* enterprise storage management

---

## Constraints

The schema uses:

* PRIMARY KEY constraints
* FOREIGN KEY constraints
* UNIQUE constraints

Purpose:

* maintain referential integrity
* prevent invalid data

---

## Indexes

Indexes improve:

* JOIN performance
* filtering performance
* query execution speed

---

## Triggers

A trigger automatically updates stock quantities when orders are inserted.

---

## Views

Views provide:

* abstraction
* simplified access
* logical data presentation

---

# Assessment 2 – Query Tuning

## Goal

The purpose of Assessment 2 is to analyze inefficient SQL queries and optimize them using Oracle tuning techniques.

The assessment demonstrates:

* execution plans
* FULL TABLE SCAN
* INDEX RANGE SCAN
* SQL rewriting
* index optimization
* query tuning

---

# Assessment 2 Files

| File                         | Purpose                             |
| ---------------------------- | ----------------------------------- |
| 01_generate_large_data.sql   | Generate large datasets             |
| 02_check_counts.sql          | Verify row counts                   |
| 03_bad_queries.sql           | Initial inefficient queries         |
| 04_execution_plan_before.sql | Execution plans before optimization |
| 05_optimized_queries.sql     | Optimized queries and indexes       |
| 06_execution_plan_after.sql  | Execution plans after optimization  |

---

# Assessment 2 Execution Order

Run all files connected as:

```text
BOOKSTORE_APP
```

Execution order:

```text
01_generate_large_data.sql
02_check_counts.sql
03_bad_queries.sql
04_execution_plan_before.sql
05_optimized_queries.sql
06_execution_plan_after.sql
```

---

# Important Concepts to Explain to the Professor

## Weak Selectivity Queries

Weak selectivity queries return large numbers of rows.

Example:

```sql
WHERE stock_quantity > 0
```

These queries often cause:

```text
FULL TABLE SCAN
```

---

## Good Selectivity Queries

Good selectivity queries return small result sets.

Example:

```sql
WHERE order_id = 1500
```

Oracle can efficiently use indexes.

---

## Join Queries

Join queries combine data from multiple tables.

Purpose:

* demonstrate relational operations
* analyze JOIN optimization

---

## FULL TABLE SCAN

Oracle reads the entire table.

Disadvantages:

* slower execution
* higher cost
* more logical reads

---

## INDEX RANGE SCAN

Oracle uses indexes to retrieve matching rows efficiently.

Advantages:

* reduced execution cost
* fewer logical reads
* faster execution

---

## SQL Rewriting

Example:

Bad:

```sql
TO_CHAR(order_date, 'YYYY') = '2025'
```

Optimized:

```sql
order_date >= DATE '2025-01-01'
AND order_date < DATE '2025-01-05'
```

Reason:

* allows Oracle to use indexes

---

## Function-Based Indexes

Example:

```sql
CREATE INDEX idx_books_lower_title
ON books(LOWER(title));
```

Purpose:

* optimize case-insensitive searches

---

# Assessment 3 – Security, Backup and Recovery

## Goal

The purpose of Assessment 3 is to implement database security, auditing and recovery planning.

The assessment demonstrates:

* users
* roles
* grants
* privilege management
* unified auditing
* backup planning
* recovery planning

---

# Assessment 3 Files

| File                       | Purpose                    |
| -------------------------- | -------------------------- |
| 01_roles_and_users.sql     | Create users and roles     |
| 02_privileges.sql          | Assign privileges          |
| 03_audit_configuration.sql | Configure unified auditing |
| 04_test_security.sql       | Test permissions           |
| 05_check_audit.sql         | Verify audit trail         |
| 06_backup_commands.md      | Backup strategy            |
| 07_recovery_scenario.md    | Recovery strategy          |

---

# Assessment 3 Execution Order

## Run as SYSTEM

```text
01_roles_and_users.sql
03_audit_configuration.sql
05_check_audit.sql
```

---

## Run as BOOKSTORE_APP

```text
02_privileges.sql
```

---

## Run using test users

### BOOKSTORE_CUSTOMER

```text
04_test_security.sql
```

### BOOKSTORE_EMPLOYEE

```text
04_test_security.sql
```

### BOOKSTORE_ADMIN

```text
04_test_security.sql
```

---

# Important Concepts to Explain to the Professor

## Role-Based Access Control

Different roles were created:

| Role                    | Responsibility             |
| ----------------------- | -------------------------- |
| BOOKSTORE_ADMIN_ROLE    | Full administrative access |
| BOOKSTORE_EMPLOYEE_ROLE | Inventory management       |
| BOOKSTORE_CUSTOMER_ROLE | Customer access            |

---

## Privilege Separation

Different users receive different privileges.

Example:

Customers:

* SELECT
* INSERT

Employees:

* SELECT
* UPDATE

Admins:

* SELECT
* INSERT
* UPDATE
* DELETE

---

## Unified Auditing

Oracle 23c Unified Auditing was configured.

The audit trail records:

* usernames
* operations
* timestamps
* accessed objects

---

## Backup Strategy

The backup strategy includes:

* full backups
* incremental backups
* archive log backups

Recovery objectives:

| Objective | Value      |
| --------- | ---------- |
| RPO       | 15 minutes |
| RTO       | 1 hour     |

---

## Recovery Scenario

Recovery process:

1. Restore latest backup
2. Apply archive logs
3. Recover transactions
4. Restart database

---

# Recommended Screenshots for Submission

## Assessment 1

* created tablespaces
* schema tables
* joins
* views
* triggers

---

## Assessment 2

* FULL TABLE SCAN
* INDEX RANGE SCAN
* execution plans before optimization
* execution plans after optimization

---

## Assessment 3

* insufficient privilege error
* audit trail results
* role and user configuration

---

# Final Notes

The project demonstrates practical Oracle Database administration concepts using a realistic enterprise-style application.

The implementation includes:

* Oracle physical schema design
* SQL query tuning
* execution plan analysis
* database security
* unified auditing
* backup and recovery planning

The project is fully executable using Docker and Oracle Database 23c Free Edition.
