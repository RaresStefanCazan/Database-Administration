-- Run as: SYSTEM
SELECT
  event_timestamp,
  dbusername,
    action_name,
    object_schema,
    object_name
FROM unified_audit_trail
WHERE object_schema = 'BOOKSTORE_APP'
ORDER BY event_timestamp DESC;
