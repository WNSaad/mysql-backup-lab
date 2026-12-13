CREATE DATABASE IF NOT EXISTS maintenance_lab;
USE maintenance_lab;

CREATE TABLE devices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE tickets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_id INT NOT NULL,
    problem VARCHAR(200) NOT NULL,
    status ENUM('open','closed') NOT NULL DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (device_id) REFERENCES devices(id),
    INDEX idx_status (status)
);

-- Sample data (fictional)
INSERT INTO devices (name, location) VALUES
    ('Printer-01', 'Office'), ('Switch-01', 'Server room'), ('PC-07', 'Lab');
INSERT INTO tickets (device_id, problem, status) VALUES
    (1, 'Paper jam', 'closed'), (2, 'Port 4 not working', 'open'), (3, 'No network', 'open');
