# API & Database Reference

This document provides technical details for the FDB Knowledge Mapping System's API and database structure.

## Database Schema (D1 SQL)

The system uses Cloudflare D1 to store relational metadata.

### `courses` Table
Stores the Bachelor and Master program curricula.
- `id`: Primary Key
- `code`: Course code (e.g., INS6058)
- `name`: English name
- `name_vi`: Vietnamese name
- `credits`: Number of credits
- `level`: 'Bachelor' or 'Master'

### `scholars` Table
Stores prominent scholars and their primary works.
- `id`: Primary Key
- `name`: Scholar name (e.g., Robert Shiller)
- `book_title`: Key textbook or publication
- `url`: Reference link

### `concepts` Table
Core knowledge pillars to be mapped.
- `id`: Primary Key
- `scholar_id`: Foreign Key to `scholars`
- `name`: Concept name (e.g., Loss Aversion)
- `description`: Detailed definition

### `knowledge_maps` Table
The alignment between concepts and courses.
- `course_id`: Foreign Key to `courses`
- `concept_id`: Foreign Key to `concepts`
- `status`: 'Present' or 'Gap'
- `evidence_note`: Justification for the mapping

---

## API Endpoints

The API is served at `https://fdb-api.luahoateam.workers.dev/api`.

### Reports
- `GET /reports/benchmark`: Returns a multilateral alignment report comparing FDB with Yale, MIT, NUS, and CFA standards.
- `GET /reports/gaps`: Returns concepts currently not covered in the curriculum.

### Data Management
- `GET /courses`: List all courses with bilingual names.
- `GET /scholars`: List all indexed scholars.
- `GET /concepts`: List all core knowledge pillars.
- `POST /mappings`: Create a new alignment record.

### Intelligence
- `GET /intelligence/suggest?concept_id=<ID>`: Returns a list of FDB courses that are semantic matches for a specific concept.

### File Storage (R2)
- `POST /files/upload`: Uploads a syllabus document to Cloudflare R2 and returns a retrieval key.
