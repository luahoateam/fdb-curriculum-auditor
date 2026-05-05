# FDB Knowledge Mapping System

An internal tool for the FDB Program Committee to audit and map academic knowledge pillars (Finance Ethics, Behavioral Finance) into the existing curriculum using the Cloudflare serverless stack.

## 🚀 Quick Start

### Prerequisites
- Node.js & npm
- Cloudflare Account (for deployment)

### Local Development
1. Clone the repository and navigate to `fdb-api`.
2. Install dependencies:
   ```bash
   npm install
   ```
3. Sync types and local database:
   ```bash
   npx wrangler types
   npx wrangler d1 migrations apply fdb-knowledge-db --local
   ```
4. Start development server:
   ```bash
   npm run dev
   ```
   Access the API and Swagger UI at `http://localhost:8787/docs`.

### Running Tests
```bash
npm test
```

## ✨ Core Features

- **Knowledge Mapping:** Link theories from global scholars (Robert Shiller, Richard Thaler, etc.) to specific FDB courses.
- **Bilingual Support:** Full support for both English and Vietnamese course names and descriptions.
- **Intelligence Suggestions:** Semantic-aware logic to suggest courses for specific concepts based on academic keywords.
- **Gap Identification:** Automatically generate reports on missing knowledge components compared to international standards (Yale, MIT, NUS, CFA).
- **R2 Storage:** Centralized repository for original syllabus and evidence documents.

## 🛠️ Tech Stack

- **Framework:** [Hono](https://hono.dev/) (Worker runtime)
- **API Documentation:** [Chanfana](https://chanfana.pages.dev/) (OpenAPI 3.1)
- **Database:** [Cloudflare D1](https://developers.cloudflare.com/d1/) (SQL)
- **Storage:** [Cloudflare R2](https://developers.cloudflare.com/r2/) (Object Storage)
- **Testing:** [Vitest](https://vitest.dev/) with [Workers Pool](https://github.com/cloudflare/vitest-pool-workers)

## 📄 Documentation

- [API Reference](./docs/REFERENCE.md)
- [Mapping Methodology](./docs/METHODOLOGY.md)
- [Tutorial: How to Audit](./docs/TUTORIAL.md)
- [Contributing](./docs/CONTRIBUTING.md)

## License

This project is for internal use by the FDB Program Committee.
