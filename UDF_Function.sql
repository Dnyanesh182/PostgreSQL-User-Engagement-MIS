-- UC9 – Create SQL Functions and UDFs

-- 🔹 Function 1: Get total engagement time for a user
CREATE OR REPLACE FUNCTION get_total_time(p_user_id INT)
RETURNS INT AS $$
BEGIN
    RETURN (
        SELECT COALESCE(SUM(time_spent), 0)
        FROM engagement_logs
        WHERE user_id = p_user_id
    );
END;
$$ LANGUAGE plpgsql;

-- 🔹 Function 2: Get total sessions for a user
CREATE OR REPLACE FUNCTION get_total_sessions(p_user_id INT)
RETURNS INT AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM engagement_logs
        WHERE user_id = p_user_id
    );
END;
$$ LANGUAGE plpgsql;

-- 🔹 Function 3: Get average engagement time
CREATE OR REPLACE FUNCTION get_avg_engagement()
RETURNS NUMERIC AS $$
BEGIN
    RETURN (
        SELECT AVG(time_spent)
        FROM engagement_logs
    );
END;
$$ LANGUAGE plpgsql;

-- 🔹 Usage Example
SELECT 
    name,
    get_total_time(user_id) AS total_time,
    get_total_sessions(user_id) AS sessions
FROM users;