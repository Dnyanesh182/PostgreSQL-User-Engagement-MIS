-- UC7 – Implement Exception Handling in Stored Procedures

CREATE OR REPLACE PROCEDURE add_user_engagement(
    p_user_id INT,
    p_course_id INT,
    p_time_spent INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Validate input
    IF p_time_spent < 0 THEN
        RAISE EXCEPTION 'Time spent cannot be negative';
    END IF;

    -- Insert engagement data
    INSERT INTO engagement_logs(user_id, course_id, time_spent)
    VALUES (p_user_id, p_course_id, p_time_spent);

    RAISE NOTICE 'Engagement data inserted successfully';

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'Invalid user_id or course_id';

    WHEN others THEN
        RAISE NOTICE 'Unexpected error occurred';
END;
$$;