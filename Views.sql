-- UC6 – Create SQL Views for MIS Reporting

-- 🔹 View 1: User Total Engagement
CREATE VIEW user_total_engagement AS
SELECT 
    u.user_id,
    u.name,
    SUM(e.time_spent) AS total_time_spent
FROM users u
LEFT JOIN engagement_logs e 
    ON u.user_id = e.user_id
GROUP BY u.user_id, u.name;

-- 🔹 View 2: Course-wise Engagement
CREATE VIEW course_engagement_summary AS
SELECT 
    c.course_name,
    SUM(e.time_spent) AS total_time_spent,
    COUNT(e.log_id) AS total_sessions
FROM courses c
LEFT JOIN engagement_logs e 
    ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 🔹 View 3: Detailed User Activity
CREATE VIEW user_activity_details AS
SELECT 
    u.name,
    c.course_name,
    e.time_spent,
    e.activity_date
FROM users u
JOIN engagement_logs e 
    ON u.user_id = e.user_id
JOIN courses c 
    ON e.course_id = c.course_id;