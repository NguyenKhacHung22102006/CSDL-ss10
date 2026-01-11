USE social_media_db;

CREATE TABLE IF NOT EXISTS posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO posts (user_id, content) VALUES 
(1, 'Hôm nay trời đẹp quá'), 
(1, 'Đi uống cafe không anh em?'),
(2, 'Check-in tại Hà Nội'),
(4, 'Lê Văn D xin chào mọi người');

CREATE OR REPLACE VIEW view_user_post AS
SELECT 
    user_id,
    COUNT(post_id) AS total_user_post
FROM posts
GROUP BY user_id;

SELECT * FROM view_user_post;

SELECT 
    u.full_name,
    v.total_user_post
FROM users u
JOIN view_user_post v ON u.user_id = v.user_id;