import { OpenAPIRoute, contentJson } from "chanfana";
import { z } from "zod";
import { CourseSchema } from "../types";

export class ListCourses extends OpenAPIRoute {
    schema = {
        tags: ["Courses"],
        summary: "List all courses",
        responses: {
            "200": {
                description: "List of courses",
                ...contentJson(z.object({
                    result: z.array(CourseSchema),
                    success: z.boolean()
                })),
            },
        },
    };

    async handle(c: any) {
        const { DB } = c.env;
        const result = await DB.prepare("SELECT * FROM courses").all();
        return {
            result: result.results,
            success: true
        };
    }
}

export class GetCourse extends OpenAPIRoute {
    schema = {
        tags: ["Courses"],
        summary: "Get a specific course",
        request: {
            params: z.object({
                id: z.string()
            })
        },
        responses: {
            "200": {
                description: "Course details",
                ...contentJson(z.object({
                    result: CourseSchema,
                    success: z.boolean()
                })),
            }
        }
    };

    async handle(c: any) {
        const { DB } = c.env;
        const { id } = await this.getValidatedData<typeof this.schema>();
        const result = await DB.prepare("SELECT * FROM courses WHERE id = ?").bind(id).first();
        return {
            result: result,
            success: true
        };
    }
}
