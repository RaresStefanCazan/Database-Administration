# Backup Commands 

Goal: prove that the database can be backed up and validated.

## Flow (What Happens)

Connect to RMAN -> Enable controlfile autobackup -> Run full backup + archivelogs -> Verify backup exists

## Step 1 - Connect to RMAN

```bash
rman target /
```

What it does:
- Opens an RMAN session connected to the target database.

## Step 2 - Enable automatic controlfile backup

```sql
CONFIGURE CONTROLFILE AUTOBACKUP ON;
```

What it does:
- Ensures Oracle automatically backs up the controlfile after backup operations.

## Step 3 - Run full backup

```sql
BACKUP DATABASE PLUS ARCHIVELOG;
```

What it does:
- Backs up the entire database and archive redo logs.
- Allows both full restore and point-in-time recovery support.

## Step 4 - Validate backup output

```sql
LIST BACKUP SUMMARY;
```

What it does:
- Shows backup pieces and confirms that backup files were created.


