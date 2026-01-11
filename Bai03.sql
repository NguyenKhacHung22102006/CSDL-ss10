CREATE DATABASE IF NOT EXISTS social_network_pro;
USE social_network_pro;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    full_name VARCHAR(100),
    gender ENUM('Nam', 'Nữ'),
    email VARCHAR(100),
    password VARCHAR(100),
    birthdate DATE,
    hometown VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, full_name, hometown) VALUES 
('user1', 'Nguyen Van A', 'Hà Nội'),
('user2', 'Tran Thi B', 'Đà Nẵng'),
('user3', 'Le Van C', 'Hà Nội'),
('user4', 'Pham Van D', 'TP.HCM'),
('user5', 'Hoang Thi E', 'Hà Nội'),
('user6', 'Vu Van F', 'Hải Phòng'),
('user7', 'Ngo Thi G', 'Hà Nội'),
('user8', 'Dang Van H', 'Cần Thơ'),
('user9', 'Bui Thi I', 'Hà Nội'),
('user10', 'Do Van K', 'TP.HCM');

EXPLAIN ANALYZE SELECT * FROM users WHERE hometown = 'Hà Nội';

CREATE INDEX idx_hometown ON users(hometown);

EXPLAIN ANALYZE SELECT * FROM users WHERE hometown = 'Hà Nội';

DROP INDEX idx_hometown ON users;