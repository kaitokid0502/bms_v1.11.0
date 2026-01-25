-- Create the bms table if it doesn't exist
CREATE TABLE IF NOT EXISTS bms (
    id VARCHAR(10) PRIMARY KEY,
    timestamp INT,
    balancing TINYINT(1),
    temp FLOAT,
    v1 FLOAT,
    v2 FLOAT,
    v3 FLOAT,
    v4 FLOAT,
    v5 FLOAT,
    v6 FLOAT,
    m1 TINYINT(1),
    m2 TINYINT(1),
    m3 TINYINT(1),
    m4 TINYINT(1),
    m5 TINYINT(1),
    m6 TINYINT(1),
    balancecmd VARCHAR(255)
);

-- Insert initial row for the simulator/BMS logic to update
INSERT IGNORE INTO
    bms (
        id,
        timestamp,
        balancing,
        temp,
        v1,
        v2,
        v3,
        v4,
        v5,
        v6,
        m1,
        m2,
        m3,
        m4,
        m5,
        m6,
        balancecmd
    )
VALUES (
        '0',
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        1,
        1,
        1,
        1,
        1,
        1,
        '0x0000'
    );

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Default user: admin / admin123
INSERT IGNORE INTO
    users (username, hashed_password)
VALUES (
        'admin',
        '$2b$12$NCygSHIQDKOynjnkLr4YDOs5BF/sAcEXCZCvCHnY2ivBMj7PvaSI2'
    );