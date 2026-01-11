CREATE DATABASE IF NOT EXISTS social_media_db;
USE social_media_db;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    gender ENUM('Nam', 'Nữ') DEFAULT 'Nam',
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    birthdate DATE,
    hometown VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, full_name, email, gender) VALUES 
('nguyena', 'Nguyễn Văn A', 'a@gmail.com', 'Nam'),
('tranb', 'Trần Thị B', 'b@gmail.com', 'Nữ'),
('nguyenc', 'Nguyễn Thị C', 'c@gmail.com', 'Nữ'),
('led', 'Lê Văn D', 'd@gmail.com', 'Nam'),
('nguyene', 'Nguyễn Văn E', 'e@gmail.com', 'Nam');

SELECT * FROM users;

CREATE OR REPLACE VIEW view_users_firstname AS
SELECT 
    user_id, 
    username, 
    full_name, 
    email, 
    created_at
FROM users
WHERE full_name LIKE 'Nguyễn%'; 

SELECT * FROM view_users_firstname;

INSERT INTO users (username, full_name, email, gender) 
VALUES ('nguyenf', 'Nguyễn Văn Mới', 'moi@gmail.com', 'Nam');

SELECT * FROM view_users_firstname;

DELETE FROM users 
WHERE username = 'nguyenf';

SELECT * FROM view_users_firstname;