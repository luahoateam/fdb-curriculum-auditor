import { fromHono } from "chanfana";
import { Hono } from "hono";

import { ListCourses } from "./endpoints/courses";
import { ListScholars, ListConcepts, GapReportEndpoint } from "./endpoints/scholars";
import { CreateMapping, UpdateMapping, SuggestCourseEndpoint } from "./endpoints/mappings";

type Bindings = {
	DB: D1Database;
	STORAGE: R2Bucket;
};

const app = new Hono<{ Bindings: Bindings }>();

// Setup Chanfana
const openapi = fromHono(app, {
	docs_url: "/docs", 
});

// Register routes one by one
openapi.get("/api/courses", ListCourses);
openapi.get("/api/scholars", ListScholars);
openapi.get("/api/concepts", ListConcepts);
openapi.get("/api/reports/gaps", GapReportEndpoint);
openapi.post("/api/mappings", CreateMapping);
openapi.put("/api/mappings/:id", UpdateMapping);
openapi.get("/api/intelligence/suggest", SuggestCourseEndpoint);

export default app;
