from flask import Blueprint, jsonify
from db import get_connection

course_bp = Blueprint("course", __name__)

# 查询某学期的所有课程（必修 + 选修）
@course_bp.route("/semester/<int:semester_id>")
def get_courses_by_semester(semester_id):
    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            sql = """
            SELECT
                c.course_name,
                c.credits,
                cc.category_name,
                cs.course_nature
            FROM course_semester cs
            JOIN course c ON cs.course_id = c.course_id
            JOIN course_category cc ON c.category_id = cc.category_id
            WHERE cs.semester_id = %s
            ORDER BY
                cs.course_nature DESC,   -- 必修在前
                cc.category_id,
                c.course_name
            """
            cursor.execute(sql, (semester_id,))
            result = cursor.fetchall()
            return jsonify(result)
    finally:
        conn.close()
