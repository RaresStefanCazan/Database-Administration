-- Run as: BOOKSTORE_APP
SELECT table_name, tablespace_name
FROM user_tables
ORDER BY table_name;

SELECT index_name, table_name, tablespace_name
FROM user_indexes
ORDER BY table_name, index_name;
