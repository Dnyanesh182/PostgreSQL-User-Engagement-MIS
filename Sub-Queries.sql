-- UC4 – Write Sub-Queries for Advanced Data Retrieval

-- 🔹 Users with above average time spent
SELECT name
FROM users
WHERE user_id IN (
    SELECT user_id
    FROM engagement_logs
    GROUP BY user_id
    HAVING SUM(time_spent) > (
        SELECT AVG(time_spent) FROM engagement_logs
    )
);

-- 🔹 Users with maximum engagement time
SELECT name
FROM users
WHERE user_id = (
    SELECT user_id
    FROM engagement_logs
    GROUP BY user_id
    ORDER BY SUM(time_spent) DESC
    LIMIT 1
);

-- 🔹 Course with highest total engagement
SELECT course_name
FROM courses
WHERE course_id = (
    SELECT course_id
    FROM engagement_logs
    GROUP BY course_id
    ORDER BY SUM(time_spent) DESC
    LIMIT 1
);

-- 🔹 Subquery in SELECT (total time per user)
SELECT 
    u.name,
    (SELECT SUM(time_spent) 
     FROM engagement_logs e 
     WHERE e.user_id = u.user_id) AS total_time
FROM users u;