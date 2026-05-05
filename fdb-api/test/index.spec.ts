import {
	env,
	createExecutionContext,
	waitOnExecutionContext,
} from "cloudflare:test";
import { describe, it, expect } from "vitest";
// @ts-ignore
import worker from "../src/index";

describe("FDB API Swagger UI", () => {
	it("renders Swagger UI at root", async () => {
		const request = new Request("http://example.com/");
		// Create an empty context to pass to `worker.fetch()`.
		const ctx = createExecutionContext();
		const response = await worker.fetch(request, env, ctx);
		// Wait for all `Promise`s passed to `ctx.waitUntil()` to settle before running test assertions.
		await waitOnExecutionContext(ctx);
		expect(await response.text()).toContain("SwaggerUI");
	});
});
