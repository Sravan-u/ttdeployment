-- ============================================
-- SMART PARKING MANAGEMENT SYSTEM - MySQL Setup
-- Run this in MySQL Command Line Client
-- ============================================

-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS smart_parking_db;

-- Step 2: Use the database
USE smart_parking_db;

-- Step 3: Verify it was created
SHOW DATABASES;

-- ============================================
-- The tables will be created AUTOMATICALLY
-- by Spring Boot (spring.jpa.hibernate.ddl-auto=update)
-- when you run the backend for the first time.
-- ============================================

-- AFTER running the backend once, you can verify tables:
-- SHOW TABLES;

-- ============================================
-- Admin account is auto-created by the app:
-- Email: admin@parking.com
-- Password: admin123
-- ============================================

-- OPTIONAL: Manually check data after running the app
-- SELECT * FROM users;
-- SELECT * FROM parking_slots;
-- SELECT * FROM bookings;

-- OPTIONAL: Reset everything (careful!)
-- DROP DATABASE smart_parking_db;
-- CREATE DATABASE smart_parking_db;
