-- UC5 – Implement DDL, DML and DCL Operations

-- 🔹 DDL (Schema Operations)

-- Add new column
ALTER TABLE users ADD COLUMN status VARCHAR(20) DEFAULT 'active';

-- Modify column type
ALTER TABLE engagement_logs ALTER COLUMN time_spent TYPE INT;

-- 🔹 DML (Data Manipulation - Main Focus)

-- INSERT
INSERT INTO users (name, email) VALUES ('David', 'david@mail.com');

-- UPDATE
UPDATE users 
SET status = 'inactive' 
WHERE user_id = 2;

-- DELETE
DELETE FROM engagement_logs 
WHERE time_spent < 30;

-- SELECT (Data Retrieval)
SELECT * FROM users;

-- Transaction Example
BEGIN;

UPDATE users SET status = 'active' WHERE user_id = 2;

COMMIT;
-- ROLLBACK; (if needed)

-- 🔹 DCL (Access Control)

-- Grant permissions
GRANT SELECT, INSERT, UPDATE ON users TO public;

-- Revoke permissions
REVOKE DELETE ON users FROM public;