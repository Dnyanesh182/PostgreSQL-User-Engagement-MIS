-- UC1 – Create Database, Tables & Insert Initial Data

-- Create Database
CREATE DATABASE user_engagement_mis;

-- Connect to DB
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

-- Summary Table
CREATE TABLE user_summary (
    user_id INT PRIMARY KEY,
    total_time INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 🔹 Insert Data into Users
INSERT INTO users (name, email) VALUES
('Alice', 'alice@mail.com'),
('Bob', 'bob@mail.com'),
('Charlie', 'charlie@mail.com');

-- 🔹 Insert Data into Courses
INSERT INTO courses (course_name) VALUES
('Python'),
('SQL'),
('Data Science');

-- 🔹 Insert Data into Engagement Logs
INSERT INTO engagement_logs (user_id, course_id, time_spent) VALUES
(1, 1, 60),
(1, 2, 40),
(2, 1, 30),
(2, 3, 90),
(3, 2, 50);