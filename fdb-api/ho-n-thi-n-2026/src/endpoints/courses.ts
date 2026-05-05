import { D1ListEndpoint, D1ReadEndpoint } from "chanfana";
import { CourseSchema } from "../types";

export const courseMeta = {
	model: {
		schema: CourseSchema,
		primaryKeys: ["id"],
		tableName: "courses",
	},
	tags: ["Courses"],
};

export class ListCourses extends D1ListEndpoint {
	_meta = courseMeta;
	dbName = "DB";
	searchFields = ["name", "code"];
	filterFields = ["level"];
}

export class GetCourse extends D1ReadEndpoint {
	_meta = courseMeta;
	dbName = "DB";
}
