-- Migration: Add Vietnamese names to courses
ALTER TABLE courses ADD COLUMN name_vi TEXT;
