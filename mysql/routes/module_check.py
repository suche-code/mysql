from flask import Blueprint, jsonify
from db import get_connection

module_check_bp = Blueprint("module_check", __name__)

@module_check_bp.route("/<int:student_id>")
def check_elective_credit(student_id):
    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            # 学生专业
            cursor.execute(
                "SELECT major_id FROM student WHERE student_id = %s",
                (student_id,)
            )
            major_id = cursor.fetchone()["major_id"]

            # 选修学分统计（学科基础 + 专业教育）
            sql = """
            SELECT
                cc.category_name,
                SUM(c.credits) AS earned_credit
            FROM student_course sc
            JOIN course c ON sc.course_id = c.course_id
            JOIN course_category cc ON c.category_id = cc.category_id
            WHERE sc.student_id = %s
              AND sc.passed = 1
              AND c.type_id = 2
            GROUP BY cc.category_id
            """
            cursor.execute(sql, (student_id,))
            earned = cursor.fetchall()

            # 要求
            cursor.execute("""
                SELECT category_id, required_credit
                FROM module_requirement
                WHERE major_id = %s
                  AND requirement_type = 'PART_REQUIRED_PLUS_CREDIT'
            """, (major_id,))
            reqs = cursor.fetchall()

            return jsonify({
                "earned": earned,
                "requirements": reqs
            })
    finally:
        conn.close()
