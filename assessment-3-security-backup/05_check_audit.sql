-- Run as: SYSTEM
-- Purpose: verify that audited actions were captured in Unified Audit Trail.

SELECT
    event_timestamp,
    dbusername,
    action_name,
    object_schema,
    object_name
FROM unified_audit_trail
WHERE object_schema = 'BOOKSTORE_APP'
  AND object_name IN ('BOOKS', 'ORDERS')
ORDER BY event_timestamp DESC;

