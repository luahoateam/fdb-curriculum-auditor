import { z } from "zod";

export const CourseSchema = z.object({
	id: z.number().int().optional(),
	code: z.string().min(3).describe("Course code (e.g. INS6058)"),
	name: z.string().min(3).describe("Course name"),
	credits: z.number().int().default(3),
	level: z.enum(["Bachelor", "Master"]),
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
	status: z.enum(["Present", "Gap"]).default("Gap"),
	evidence_note: z.string().optional(),
	r2_file_key: z.string().optional(),
});
