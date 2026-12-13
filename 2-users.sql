-- Least privilege: each account gets only what it needs.
-- Replace CHANGE_ME before running. Do not upload real passwords.
CREATE USER 'lab_reader'@'localhost' IDENTIFIED BY 'CHANGE_ME';
GRANT SELECT ON maintenance_lab.* TO 'lab_reader'@'localhost';

CREATE USER 'lab_technician'@'localhost' IDENTIFIED BY 'CHANGE_ME';
GRANT SELECT, INSERT, UPDATE ON maintenance_lab.* TO 'lab_technician'@'localhost';
