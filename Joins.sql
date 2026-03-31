-- UC3 – Implement Different Joins for Multi-Table Data Retrieval

-- 🔹 INNER JOIN (only matching records)
SELECT u.name, c.course_name, e.time_spent
FROM users u
INNER JOIN engagement_logs e ON u.user_id = e.user_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- 🔹 LEFT JOIN (all users, even if no engagement)
SELECT u.name, c.course_name, e.time_spent
FROM users u
LEFT JOIN engagement_logs e ON u.user_id = e.user_id
LEFT JOIN courses c ON e.course_id = c.course_id;

-- 🔹 RIGHT JOIN (all courses, even if no users)
SELECT u.name, c.course_name, e.time_spent
FROM users u
RIGHT JOIN engagement_logs e ON u.user_id = e.user_id
RIGHT JOIN courses c ON e.course_id = c.course_id;

-- 🔹 FULL JOIN (all users and courses)
SELECT u.name, c.course_name, e.time_spent
FROM users u
FULL JOIN engagement_logs e ON u.user_id = e.user_id
FULL JOIN courses c ON e.course_id = c.course_id;