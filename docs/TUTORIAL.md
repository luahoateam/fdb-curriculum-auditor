# Tutorial: How to Audit the FDB Curriculum

This tutorial guides you through the process of auditing the curriculum and identifying gaps in Finance Ethics and Behavioral Finance.

## Prerequisites
- Access to the [FDB API Swagger UI](https://fdb-api.luahoateam.workers.dev/docs).
- A valid course syllabus (PDF or Text).

## Step 1: Browse Existing Gaps
1. Open the Swagger UI.
2. Expand the **Reports** section.
3. Execute `GET /api/reports/gaps`.
4. Review the list of missing concepts (e.g., "Animal Spirits", "Market Integrity").

## Step 2: Use Intelligence to Find a Match
If you suspect a course might cover a missing concept:
1. Copy the `id` of the concept from `GET /api/concepts`.
2. Navigate to `GET /api/intelligence/suggest`.
3. Enter the `concept_id` and execute.
4. The system will return a list of FDB courses that are potential candidates for this concept.

## Step 3: Create a Knowledge Map
Once you confirm a match:
1. Navigate to `POST /api/mappings`.
2. Enter the `course_id` and `concept_id`.
3. Set `status` to `Present`.
4. In `evidence_note`, write exactly where this is covered (e.g., "Covered in Week 5: Market Psychology").
5. (Optional) Upload the syllabus file to `POST /api/files/upload` first and paste the resulting key into `r2_file_key`.

## Step 4: Verify the Benchmark
1. Navigate to `GET /api/reports/benchmark`.
2. Verify that your new mapping has changed the status from `MISSING` to `MATCHED` for the relevant international standard.
