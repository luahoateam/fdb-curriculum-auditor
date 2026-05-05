# Specification: FDB Knowledge Mapping

## Goal
Implement a Knowledge Mapping system to audit the FDB curriculum for Ethics and Behavioral Finance gaps.

## Functional Requirements
- Store courses, scholars, and concepts in D1.
- Map concepts to courses with evidence notes.
- Store syllabus files in R2.
- Auto-generate gap reports.
- Smart suggestion for course mapping.

## Technical Architecture
- Hono Worker with Chanfana for OpenAPI documentation.
- D1 for relational metadata.
- R2 for document storage.
