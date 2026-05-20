# Crash Recovery Scenario 

Goal: simulate a database crash and recover data using backups.

## Flow (What Happens)

Crash occurs -> Start in MOUNT mode -> Restore datafiles -> Apply redo (recover) -> Open database -> Validate data

## Step 1 - Connect to RMAN

```bash
rman target /
```

What it does:
- Opens RMAN connected to the target database.

## Step 2 - Start database in MOUNT mode

```sql
STARTUP MOUNT;
```

What it does:
- Mounts controlfile so restore/recovery operations can run.

## Step 3 - Restore database files

```sql
RESTORE DATABASE;
```

What it does:
- Restores datafiles from the latest available backup.

## Step 4 - Recover database

```sql
RECOVER DATABASE;
```

What it does:
- Applies archived redo logs to recover committed transactions after backup time.

## Step 5 - Open database

```sql
ALTER DATABASE OPEN;
```

What it does:
- Opens the recovered database for normal use.

## Step 6 - Validate business data

```sql
SELECT COUNT(*) FROM bookstore_app.books;
SELECT COUNT(*) FROM bookstore_app.orders;
SELECT COUNT(*) FROM bookstore_app.order_items;
```

What it does:
- Confirms core application tables are accessible and contain data.

