import { OpenAPIRoute, contentJson } from "chanfana";
import { z } from "zod";
import { KnowledgeMapSchema } from "../types";

export class CreateMapping extends OpenAPIRoute {
    schema = {
        tags: ["Mappings"],
        summary: "Create a new mapping",
        request: {
            body: contentJson(KnowledgeMapSchema)
        },
        responses: {
            "200": {
                description: "Mapping created successfully",
                ...contentJson(z.object({
                    success: z.boolean()
                }))
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const data = await this.getValidatedData<typeof this.schema>();
        const body = data.body;
        
        await DB.prepare(
            "INSERT INTO knowledge_maps (course_id, concept_id, status, evidence_note) VALUES (?, ?, ?, ?)"
        ).bind(body.course_id, body.concept_id, body.status || 'Gap', body.evidence_note || '').run();
        
        return { success: true };
    }
}

export class UpdateMapping extends OpenAPIRoute {
    schema = {
        tags: ["Mappings"],
        summary: "Update a mapping",
        request: {
            params: z.object({
                id: z.string()
            }),
            body: contentJson(KnowledgeMapSchema)
        },
        responses: {
            "200": {
                description: "Mapping updated successfully",
                ...contentJson(z.object({
                    success: z.boolean()
                }))
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const { id, body } = await this.getValidatedData<typeof this.schema>();
        
        await DB.prepare(
            "UPDATE knowledge_maps SET status = ?, evidence_note = ? WHERE id = ?"
        ).bind(body.status, body.evidence_note, id).run();
        
        return { success: true };
    }
}

export class SuggestCourseEndpoint extends OpenAPIRoute {
    schema = {
        tags: ["Intelligence"],
        summary: "Suggest suitable courses for a specific concept based on keywords",
        request: {
            query: z.object({
                concept_id: z.string().describe("Concept ID to search for")
            })
        },
        responses: {
            "200": {
                description: "Suggested courses",
                ...contentJson(z.array(z.object({
                    course_id: z.number(),
                    course_code: z.string(),
                    course_name: z.string(),
                    reason: z.string()
                })))
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const data = await this.getValidatedData<typeof this.schema>();
        const concept_id = parseInt(data.query.concept_id);
        
        const concept = await DB.prepare("SELECT name FROM concepts WHERE id = ?").bind(concept_id).first();
        if (!concept) return [];

        const name = concept.name.toLowerCase();
        
        const mappingDictionary: Record<string, string[]> = {
            'ethics': ['philosophy', 'law', 'methodology', 'professional', 'society'],
            'behavioral': ['marketing', 'social', 'media', 'analysis', 'consumer'],
            'nudge': ['marketing', 'social', 'decision', 'consumer'],
            'loss aversion': ['analysis', 'risk', 'investment', 'finance'],
            'animal spirits': ['analysis', 'economic', 'finance', 'behavioral'],
            'good society': ['philosophy', 'society', 'technology', 'economics']
        };

        const relatedKeywords = Object.entries(mappingDictionary)
            .filter(([key]) => name.includes(key))
            .flatMap(([_, values]) => values);
        
        relatedKeywords.push(name.split(' ')[0]);

        const keywordParams = relatedKeywords.map(k => `%${k}%`);
        const placeholders = keywordParams.map(() => "name LIKE ?").join(" OR ");
        const query = `
            SELECT id as course_id, code as course_code, name as course_name, 
            'Semantic/Keyword match' as reason
            FROM courses 
            WHERE ${placeholders}
            LIMIT 5
        `;
        
        const result = await DB.prepare(query).bind(...keywordParams).all();
        return result.results;
    }
}
