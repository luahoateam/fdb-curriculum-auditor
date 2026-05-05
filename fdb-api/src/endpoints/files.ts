import { OpenAPIRoute, contentJson } from "chanfana";
import { z } from "zod";

export class UploadSyllabusEndpoint extends OpenAPIRoute {
    schema = {
        tags: ["Files"],
        summary: "Upload a syllabus file to R2",
        request: {
            body: {
                content: {
                    'multipart/form-data': {
                        schema: z.object({
                            file: z.any().describe("The syllabus file (PDF/DOCX)"),
                            course_code: z.string().describe("The course code this file belongs to")
                        })
                    }
                }
            }
        },
    };

    async handle(c: any) {
        const { STORAGE } = c.env;
        const formData = await c.req.formData();
        const file = formData.get('file');
        const course_code = formData.get('course_code');

        if (!file || !(file instanceof File)) {
            return c.json({ success: false, error: "No file provided" }, 400);
        }

        const key = `syllabi/${course_code}/${file.name}`;
        await STORAGE.put(key, await file.arrayBuffer(), {
            httpMetadata: { contentType: file.type }
        });

        return {
            success: true,
            key: key,
            url: `/api/files/download?key=${encodeURIComponent(key)}`
        };
    }
}
