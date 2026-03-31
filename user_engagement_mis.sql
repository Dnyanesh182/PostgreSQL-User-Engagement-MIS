-- UC1 – Create Database and Tables for User Engagement MIS

-- Create Database
CREATE DATABASE user_engagement_mis;

-- Connect to Database
-- \c user_engagement_mis

-- Users Table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Courses Table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

-- Engagement Logs Table
CREATE TABLE engagement_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    course_id INT REFERENCES courses(course_id),
    time_spent INT CHECK (time_spent >= 0),
    activity_date DATE DEFAULT CURRENT_DATE
);

-- Summary Table (for MIS Reporting)
CREATE TABLE user_summary (
    user_id INT PRIMARY KEY,
    total_time INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);