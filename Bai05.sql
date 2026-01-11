CREATE DATABASE IF NOT EXISTS social_network_pro;
USE social_network_pro;

DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS friends;
DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    full_name VARCHAR(100),
    email VARCHAR(100),
    hometown VARCHAR(100),
    password VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users (username, full_name, email, hometown) VALUES 
('an_nguyen', 'Nguyen Van An', 'an@gmail.com', 'Hà Nội'),
('binh_tran', 'Tran Thi Binh', 'binh@gmail.com', 'Đà Nẵng'),
('cuong_le', 'Le Van Cuong', 'cuong@gmail.com', 'Hà Nội'),
('dung_pham', 'Pham Tuan Dung', 'dung@gmail.com', 'Hà Nội'),
('em_hoang', 'Hoang Van Em', 'em@gmail.com', 'TP.HCM');

INSERT INTO posts (user_id, content, created_at) VALUES 
(1, 'Chuc mung nam moi 2026', '2026-01-01 08:00:00'),
(1, 'Ha Noi mua thu', '2026-09-01 09:00:00'),
(3, 'Cafe Ho Guom', '2026-02-02 10:00:00'),
(3, 'Cuoi tuan vui ve', '2026-02-03 11:00:00'),
(4, 'Checkin West Lake', '2026-03-01 15:00:00'),
(2, 'Da Nang dep qua', '2026-04-01 10:00:00');

EXPLAIN ANALYZE 
SELECT 
    u.user_id, 
    u.username, 
    u.hometown, 
    p.post_id, 
    p.content
FROM users u
JOIN posts p ON u.user_id = p.user_id
WHERE u.hometown = 'Hà Nội'
ORDER BY u.username DESC
LIMIT 10;

CREATE INDEX idx_hometown ON users(hometown);

EXPLAIN ANALYZE 
SELECT 
    u.user_id, 
    u.username, 
    u.hometown, 
    p.post_id, 
    p.content
FROM users u
JOIN posts p ON u.user_id = p.user_id
WHERE u.hometown = 'Hà Nội'
ORDER BY u.username DESC
LIMIT 10;

DROP INDEX idx_hometown ON users;