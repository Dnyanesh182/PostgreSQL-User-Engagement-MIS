-- UC2 – Generate MIS Summary Tables using Complex Joins

-- Create Summary Table for MIS Reporting
CREATE TABLE user_engagement_summary AS
SELECT 
    u.user_id,
    u.name,
    u.email,
    c.course_name,
    COALESCE(SUM(e.time_spent), 0) AS total_time_spent,
    COUNT(e.log_id) AS total_sessions
FROM users u
LEFT JOIN engagement_logs e 
    ON u.user_id = e.user_id
LEFT JOIN courses c 
    ON e.course_id = c.course_id
GROUP BY u.user_id, u.name, u.email, c.course_name
ORDER BY u.user_id;