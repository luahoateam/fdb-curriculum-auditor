import { fromHono } from "chanfana";
import { Hono } from "hono";
import { ListCourses, GetCourse } from "./endpoints/courses";

type Bindings = {
	DB: D1Database;
	STORAGE: R2Bucket;
};

const app = new Hono<{ Bindings: Bindings }>();

// Setup Chanfana
const openapi = fromHono(app, {
	docs_url: "/", // Root URL displays Swagger UI
});

// Register routes
openapi.get("/api/courses", ListCourses);
openapi.get("/api/courses/:id", GetCourse);

export default app;
