Assessment 1 – Physical Schema Design
Project Overview

The chosen application is an Online Bookstore Management System.

The database is designed to manage:

books
authors
categories
customers
orders
payments

The database contains multiple related entities and supports transactional operations specific to an online bookstore.

Database Physical Design
Tablespaces

Two tablespaces were created:

BOOKSTORE_DATA

Used for storing:

tables
application data
BOOKSTORE_INDEX

Used for storing:

indexes

This separation improves:

administration
storage management
query performance
Schema Design

The application schema was created using the user:

BOOKSTORE_APP

The following database objects were implemented:

tables
primary keys
foreign keys
indexes
views
Implemented Tables
AUTHORS

Stores information about book authors.

CATEGORIES

Stores book categories.

BOOKS

Stores information about books available in the store.

CUSTOMERS

Stores customer information.

ORDERS

Stores customer orders.

ORDER_ITEMS

Stores products included in each order.

PAYMENTS

Stores payment information.

Indexing Strategy

Indexes were created on:

foreign keys
frequently searched columns
order dates
book titles

Purpose:

improve JOIN performance
optimize filtering
reduce query execution time
Testing

Test data was inserted successfully.

Multiple JOIN queries were executed in order to validate:

referential integrity
data consistency
query correctness
Conclusion

The physical schema successfully implements:

data organization
integrity constraints
storage separation using tablespaces
indexing strategy for performance optimization

The database is prepared for future optimization and tuning activities.