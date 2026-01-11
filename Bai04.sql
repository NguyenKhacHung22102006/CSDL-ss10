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
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users (username, full_name, email) VALUES 
('an_nguyen', 'Nguyen Van An', 'an@gmail.com'),
('binh_tran', 'Tran Thi Binh', 'binh@gmail.com'),
('cuong_le', 'Le Van Cuong', 'cuong@gmail.com');

INSERT INTO posts (user_id, content, created_at) VALUES 
(1, 'Happy New Year 2026', '2026-01-01 08:00:00'),
(1, 'Du lich nam 2026', '2026-05-01 09:00:00'),
(1, 'Ky niem nam cu 2025', '2025-12-31 20:00:00'),
(2, 'Chao moi nguoi', '2026-02-02 10:00:00');

EXPLAIN ANALYZE 
SELECT post_id, content, created_at 
FROM posts 
WHERE user_id = 1 AND YEAR(created_at) = 2026;

CREATE INDEX idx_created_at_user_id ON posts(created_at, user_id);

EXPLAIN ANALYZE 
SELECT post_id, content, created_at 
FROM posts 
WHERE user_id = 1 AND YEAR(created_at) = 2026;

EXPLAIN ANALYZE 
SELECT user_id, username, email 
FROM users 
WHERE email = 'an@gmail.com';

CREATE UNIQUE INDEX idx_email ON users(email);

EXPLAIN ANALYZE 
SELECT user_id, username, email 
FROM users 
WHERE email = 'an@gmail.com';

DROP INDEX idx_created_at_user_id ON posts;
DROP INDEX idx_email ON users;