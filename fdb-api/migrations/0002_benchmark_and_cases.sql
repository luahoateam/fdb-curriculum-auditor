-- Migration: Add Benchmark and Case Studies tables

-- Table for international benchmark courses
CREATE TABLE IF NOT EXISTS benchmark_courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    institution TEXT NOT NULL, -- Yale, MIT, NUS, RMIT, CFA, etc.
    course_code TEXT,
    course_name TEXT NOT NULL,
    description TEXT,
    is_mandatory BOOLEAN DEFAULT 0,
    source_url TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Table for CFA Ethics Case Studies
CREATE TABLE IF NOT EXISTS case_studies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    category TEXT, -- e.g., 'Professionalism', 'Conflicts of Interest'
    summary TEXT NOT NULL,
    lesson_learned TEXT,
    source_reference TEXT, -- e.g., 'CFA Ethics in Practice Casebook'
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Indices for performance
CREATE INDEX IF NOT EXISTS idx_benchmark_institution ON benchmark_courses(institution);
CREATE INDEX IF NOT EXISTS idx_cases_category ON case_studies(category);
