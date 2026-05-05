import { OpenAPIRoute, contentJson } from "chanfana";
import { z } from "zod";

export class BenchmarkReportEndpoint extends OpenAPIRoute {
    schema = {
        tags: ["Reports"],
        summary: "Compare FDB curriculum with international standards (Yale, MIT, NUS, RMIT, CFA)",
    };

    async handle(c: any) {
        const { DB } = c.env;
        
        // Report based on knowledge_maps to show specific conceptual alignment
        const query = `
            SELECT 
                s.name as institution, 
                c.name as standard_concept,
                km.status,
                co.code || ' ' || co.name || ' (' || co.name_vi || ')' as fdb_equivalent,
                km.evidence_note
            FROM concepts c
            JOIN scholars s ON c.scholar_id = s.id
            LEFT JOIN knowledge_maps km ON c.id = km.concept_id
            LEFT JOIN courses co ON km.course_id = co.id
            ORDER BY s.name, c.name
        `;
        
        const result = await DB.prepare(query).all();
        return result.results;
    }
}

export class ListCaseStudies extends OpenAPIRoute {
    schema = {
        tags: ["Resources"],
        summary: "List ethics case studies for curriculum integration",
        responses: {
            "200": {
                description: "List of case studies",
                ...contentJson(z.array(z.object({
                    id: z.number(),
                    title: z.string(),
                    category: z.string(),
                    summary: z.string(),
                    lesson_learned: z.string()
                }))),
            },
        },
    };

    async handle(c: any) {
        const { DB } = c.env;
        const result = await DB.prepare("SELECT * FROM case_studies").all();
        return result.results;
    }
}
