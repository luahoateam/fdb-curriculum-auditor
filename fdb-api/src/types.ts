import { z } from "zod";
import { extendZodWithOpenApi } from "chanfana";

// Initialize OpenAPI extensions
extendZodWithOpenApi(z);

export const CourseSchema = z.object({
	id: z.number().int().optional(),
	code: z.string().min(3),
	name: z.string().min(3),
	credits: z.number().int().default(3),
	level: z.string(), // Use string to avoid enum issues for now
	created_at: z.string().datetime().optional(),
});

export const ScholarSchema = z.object({
	id: z.number().int().optional(),
	name: z.string().min(3),
	book_title: z.string().optional(),
	url: z.string().url().optional(),
});

export const ConceptSchema = z.object({
	id: z.number().int().optional(),
	scholar_id: z.number().int(),
	name: z.string().min(2),
	description: z.string().optional(),
});

export const KnowledgeMapSchema = z.object({
	id: z.number().int().optional(),
	course_id: z.number().int(),
	concept_id: z.number().int(),
	status: z.string().optional(),
	evidence_note: z.string().optional(),
	r2_file_key: z.string().optional(),
});
