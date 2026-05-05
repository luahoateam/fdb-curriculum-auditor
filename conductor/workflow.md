# Workflow: GStack & TDD for FDB Project

To ensure high technical integrity, every sub-task follows this lifecycle:

## 1. Lifecycle: GStack
- **Think:** Analyze requirements, check documentation, and define the expected outcome.
- **Plan:** Outline the technical approach, file changes, and test cases.
- **Build:** Implement the logic using surgical edits.
- **Review:** Peer review the code for style, patterns, and security.
- **Test:** Validate against requirements and run automated tests.
- **Verify (Mandatory):** Execute `verification-before-completion` protocol to ensure 100% technical integrity.
- **Ship:** Deploy (local/remote) and confirm stability.
- **Reflect:** Note learnings or technical debt for future turns.

## 2. Core Mandate: TDD (Test-Driven Development)
- **Red:** Write a failing test for the new feature/fix.
- **Green:** Write the minimum code necessary to pass the test.
- **Refactor:** Clean up the code while keeping tests green.
- **Verify Local:** Use `wrangler dev` and Vitest to ensure everything works in the local Cloudflare environment before deployment.
