# Implementation Plan: FDB Knowledge Mapping System

This plan outlines the steps to build the FDB Knowledge Mapping system on Cloudflare.

## Phase 1: Setup & Infrastructure
Initialize the project and Cloudflare resources.
- [ ] Initialize Hono project with Chanfana.
- [ ] Configure `wrangler.jsonc` with D1 and R2 bindings.
- [ ] Create Cloudflare D1 database and R2 bucket.
**Skills:** `cloudflare-worker-builder`, `wrangler`, `cloudflare`.

## Phase 2: Database Design & Migration
Define the SQL schema and apply it to D1.
- [ ] Create migration file for `courses`, `scholars`, `concepts`, and `knowledge_maps`.
- [ ] Apply migrations to local and remote D1.
- [ ] Verify table structures.
**Skills:** `database-design`, `d1-migration`.

## Phase 3: Data Import & Seeding
Populate the database with existing curriculum data.
- [ ] Extract course list from `3. Cử Nhân FDB 52026_text.txt` and `3. ThS-FDB 52026_text.txt`.
- [ ] Create a seed script to import courses into D1.
- [ ] Add initial scholars and concepts (Shiller, Thaler, Ariely).
**Skills:** `db-seed`.

## Phase 4: API Development (Hono + Chanfana)
Build the RESTful API with auto-generated documentation.
- [ ] Implement `GET /courses` and `GET /concepts`.
- [ ] Implement `POST /scholars` and `POST /concepts`.
- [ ] Implement `PUT /mapping` with gap analysis logic.
- [ ] Implement `GET /reports/gaps` for automated reporting.
**Skills:** `hono`.

## Phase 5: R2 Integration
Handle syllabus and evidence file storage.
- [ ] Implement `POST /files/upload` to R2.
- [ ] Link uploaded files to `knowledge_maps`.
**Skills:** `wrangler`.

## Phase 6: Smart Suggestion Logic
Enhance the mapping experience.
- [ ] Implement SQL-based keyword matching for auto-suggestions.
- [ ] Validate suggestions with sample data.
**Skills:** `database-design`.

## Phase 7: Deployment & Final Validation
Go live and perform end-to-end testing.
- [ ] Deploy to Cloudflare Workers.
- [ ] Perform a full audit of the Master's program using the tool.
- [ ] Export final gap report for VNU.
**Skills:** `wrangler`, `hono`.
