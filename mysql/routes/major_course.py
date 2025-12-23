from flask import Blueprint, jsonify
from db import get_connection

major_course_bp = Blueprint("major_course", __name__)

@major_course_bp.route("/<int:major_id>/courses")
def get_major_courses(major_id):
    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            sql = """
            SELECT
                c.course_name,
                cc.category_name,
                c.credits,
                ct.type_name AS course_nature,
                s.semester_name
            FROM course_semester cs
            JOIN course c ON cs.course_id = c.course_id
            JOIN course_category cc ON c.category_id = cc.category_id
            JOIN course_type ct ON c.type_id = ct.type_id
            JOIN semester s ON cs.semester_id = s.semester_id
            WHERE cs.major_id = %s
            ORDER BY cs.semester_id, cc.category_id
            """
            cursor.execute(sql, (major_id,))
            return jsonify(cursor.fetchall())
    finally:
        conn.close()
