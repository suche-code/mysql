from flask import Blueprint, jsonify, request
from db import get_connection

student_required_bp = Blueprint("student_required", __name__)
@student_required_bp.route("/by-name/<student_name>")
def get_remaining_required_by_name(student_name):
    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            # 1️⃣ 查学生 & 专业 & 当前学期
            cursor.execute("""
                SELECT student_id, student_name, major_id, current_semester
                FROM student
                WHERE student_name = %s
            """, (student_name,))
            student = cursor.fetchone()
            if not student:
                return jsonify([])

            major_id = student["major_id"]
            current_semester_id = student["current_semester"]  # ⭐ 用数据库字段

            # 2️⃣ 查询未来学期（当前及以后的）必修课
            cursor.execute("""
                SELECT
                    c.course_name,
                    c.credits,
                    cs.semester_id,
                    cat.category_name
                FROM course_semester cs
                JOIN course c ON cs.course_id = c.course_id
                JOIN course_type ct ON c.type_id = ct.type_id
                JOIN course_category cat ON c.category_id = cat.category_id
                WHERE cs.major_id = %s
                  AND ct.type_name = '必修'
                  AND cs.semester_id >= %s
                ORDER BY cs.semester_id
            """, (major_id, current_semester_id))

            result = cursor.fetchall()
            return jsonify(result)

    finally:
        conn.close()
