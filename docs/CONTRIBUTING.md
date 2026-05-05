# Contributing to FDB Knowledge Base

This guide explains how to add new data (Scholars, Concepts, Courses) to the FDB Knowledge Mapping system.

## Adding a New Scholar
To add a new scholar or institution to the benchmark database:
1. Use `POST /api/scholars`.
2. Body format:
   ```json
   {
     "name": "Dan Ariely",
     "book_title": "Predictably Irrational",
     "url": "https://danariely.com/"
   }
   ```

## Adding Core Concepts
Once a scholar is added, define their core theories:
1. Use `POST /api/concepts`.
2. You must provide the `scholar_id`.
3. Body format:
   ```json
   {
     "scholar_id": 5,
     "name": "Choice Architecture",
     "description": "The design of different ways in which choices can be presented to consumers."
   }
   ```

## Updating the FDB Curriculum
If a new course is added to the Bachelor or Master program:
1. Use `POST /api/courses`.
2. Ensure you provide both the English name and the Vietnamese name (`name_vi`).
3. Set the `level` as either `Bachelor` or `Master`.

## Technical Contributions
If you wish to modify the API or the Intelligence logic:
1. Ensure all changes are verified with `npm test`.
2. Deploy to the development environment first using `npx wrangler deploy --env dev`.
3. Run the `scripts/verify-mapping.js` script to confirm the intelligence logic still works.
