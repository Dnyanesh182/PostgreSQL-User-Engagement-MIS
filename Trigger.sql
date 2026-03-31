-- UC8 – Create Trigger to Update Summary Table on Insert

-- 🔹 Trigger Function
CREATE OR REPLACE FUNCTION update_user_summary()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO user_summary(user_id, total_time)
    VALUES (NEW.user_id, NEW.time_spent)
    
    ON CONFLICT (user_id)
    DO UPDATE SET
        total_time = user_summary.total_time + NEW.time_spent,
        last_updated = CURRENT_TIMESTAMP;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 🔹 Trigger
CREATE TRIGGER trg_update_user_summary
AFTER INSERT ON engagement_logs
FOR EACH ROW
EXECUTE FUNCTION update_user_summary();