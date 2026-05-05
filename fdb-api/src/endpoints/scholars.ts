import { OpenAPIRoute, contentJson } from "chanfana";
import { z } from "zod";
import { ScholarSchema, ConceptSchema } from "../types";

export class ListScholars extends OpenAPIRoute {
    schema = {
        tags: ["Scholars"],
        summary: "List all scholars",
        responses: {
            "200": {
                description: "List of scholars",
                ...contentJson(z.object({
                    result: z.array(ScholarSchema),
                    success: z.boolean()
                })),
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const result = await DB.prepare("SELECT * FROM scholars").all();
        return {
            result: result.results,
            success: true
        };
    }
}

export class ListConcepts extends OpenAPIRoute {
    schema = {
        tags: ["Concepts"],
        summary: "List all concepts",
        responses: {
            "200": {
                description: "List of concepts",
                ...contentJson(z.object({
                    result: z.array(ConceptSchema),
                    success: z.boolean()
                })),
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const result = await DB.prepare("SELECT * FROM concepts").all();
        return {
            result: result.results,
            success: true
        };
    }
}

export class GapReportEndpoint extends OpenAPIRoute {
    schema = {
        tags: ["Reports"],
        summary: "Identify missing core concepts in the curriculum",
        responses: {
            "200": {
                description: "List of missing concepts",
                ...contentJson(z.array(z.object({
                    concept_name: z.string(),
                    scholar_name: z.string(),
                    description: z.string()
                }))),
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        
        const query = `
            SELECT c.name as concept_name, s.name as scholar_name, c.description 
            FROM concepts c
            JOIN scholars s ON c.scholar_id = s.id
            WHERE c.id NOT IN (
                SELECT concept_id FROM knowledge_maps WHERE status = 'Present'
            )
        `;
        
        const result = await DB.prepare(query).all();
        return result.results;
    }
}
