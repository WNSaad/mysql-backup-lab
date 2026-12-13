@echo off
rem Usage: restore.bat backups\file.sql
rem Restores into a separate test database, so the original is not touched.
set MYSQL_BIN=C:\xampp\mysql\bin
if "%~1"=="" (echo Usage: restore.bat backups\file.sql & exit /b 1)
"%MYSQL_BIN%\mysql.exe" -u root -e "DROP DATABASE IF EXISTS maintenance_restore; CREATE DATABASE maintenance_restore;"
"%MYSQL_BIN%\mysql.exe" -u root maintenance_restore < "%~1"
if errorlevel 1 (echo Restore FAILED & exit /b 1)
"%MYSQL_BIN%\mysql.exe" -u root -e "SELECT (SELECT COUNT(*) FROM maintenance_lab.tickets) AS original, (SELECT COUNT(*) FROM maintenance_restore.tickets) AS restored;"
