-- Initial migration for FDB Knowledge Mapping

-- Bảng lưu trữ học phần
CREATE TABLE IF NOT EXISTS courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    credits INTEGER DEFAULT 3,
    level TEXT CHECK(level IN ('Bachelor', 'Master')) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Bảng lưu trữ học giả
CREATE TABLE IF NOT EXISTS scholars (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    book_title TEXT,
    url TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Bảng lưu trữ khái niệm cốt lõi
CREATE TABLE IF NOT EXISTS concepts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    scholar_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (scholar_id) REFERENCES scholars(id)
);

-- Bảng ánh xạ tri thức (Knowledge Map)
CREATE TABLE IF NOT EXISTS knowledge_maps (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    course_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    status TEXT CHECK(status IN ('Present', 'Gap')) NOT NULL DEFAULT 'Gap',
    evidence_note TEXT,
    r2_file_key TEXT,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (concept_id) REFERENCES concepts(id),
    UNIQUE(course_id, concept_id)
);

-- Indices for performance
CREATE INDEX IF NOT EXISTS idx_courses_code ON courses(code);
CREATE INDEX IF NOT EXISTS idx_concepts_name ON concepts(name);
CREATE INDEX IF NOT EXISTS idx_maps_status ON knowledge_maps(status);
