USE social_network_pro;

INSERT INTO posts (user_id, content, created_at) VALUES 
(1, 'Post them 1', NOW()),
(1, 'Post them 2', NOW()),
(1, 'Post them 3', NOW()),
(1, 'Post them 4', NOW()),
(1, 'Post them 5', NOW()),
(1, 'Post them 6', NOW());

DROP VIEW IF EXISTS view_users_summary;

CREATE VIEW view_users_summary AS
SELECT 
    u.user_id,
    u.username,
    COUNT(p.post_id) AS total_posts
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username;

SELECT 
    user_id,
    username,
    total_posts
FROM view_users_summary
WHERE total_posts > 5;