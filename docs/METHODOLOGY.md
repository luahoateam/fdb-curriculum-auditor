# Mapping Methodology & Intelligence

This document explains the conceptual framework and logic behind the FDB Knowledge Mapping system.

## 1. Benchmarking Strategy

To ensure the FDB (Fintech and Digital Business) programs meet international standards, the system compares local curriculum data against three primary benchmarks:

### Academic Leaders
- **Yale University (GS Nicholas Barberis):** Core theories in Behavioral Finance (Cognitive Biases, Limits to Arbitrage).
- **MIT (GS Stephanie Mehos):** Ethics in Finance and Regulatory Impact.
- **NUS/HKU:** Regional excellence in Fintech regulation and Digital Trust.

### Professional Standards
- **CFA Institute:** The Seven Standards of Professional Conduct. The system uses these to audit whether students are prepared for the global job market.

## 2. Intelligence & Semantic Matching

The system uses a custom "Knowledge Dictionary" to perform semantic alignment between abstract concepts and practical course titles.

### How it works:
1. **Keyword Expansion:** When searching for a concept like "Prospect Theory", the system doesn't just look for that phrase. It expands the search to related areas like "Risk Management", "Investment", and "Analysis".
2. **Ranking:** Courses that contain strong keyword matches are ranked higher in the `GET /intelligence/suggest` API.
3. **Manual Override:** While the system provides suggestions, the FDB Committee has the final say through the Mapping interface.

## 3. Gap Identification Logic

A "Gap" is defined as a **Core Knowledge Pillar** (identified in international benchmarks) that has no corresponding `Present` status in the `knowledge_maps` table for the target program (Bachelor or Master).

- **Critical Gaps:** Concepts that are mandatory at Yale or CFA but completely missing in FDB.
- **Partial Gaps:** Concepts that are mentioned but lack an evidence-based link to a specific course syllabus stored in R2.
