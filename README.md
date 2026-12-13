# MySQL Backup and Recovery Lab

A practice lab on database administration using XAMPP (MariaDB/MySQL) on Windows.

## What it covers
- Table design with keys and an index
- User accounts with least privilege
- Timestamped backups with `mysqldump`
- Restore into a separate database and compare row counts

## Steps
1. Start MySQL from XAMPP.
2. Import `1-schema.sql`, then `2-users.sql` (change the passwords first).
3. Run `backup.bat`.
4. Run `restore.bat backups\<file>.sql`.
5. Daily backup at 9 PM (Command Prompt):
   `schtasks /create /tn "LabBackup" /tr "C:\path\to\backup.bat" /sc daily /st 21:00`
