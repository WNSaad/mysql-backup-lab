@echo off
set MYSQL_BIN=C:\xampp\mysql\bin
set BACKUP_DIR=%~dp0backups
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set STAMP=%%i
"%MYSQL_BIN%\mysqldump.exe" -u root --single-transaction --routines maintenance_lab > "%BACKUP_DIR%\maintenance_%STAMP%.sql"
if errorlevel 1 (echo Backup FAILED & exit /b 1)
echo Backup saved: maintenance_%STAMP%.sql
