from flask import Blueprint, request, jsonify
from db import get_connection

student_info_bp = Blueprint("student_info", __name__)

@student_info_bp.route("/add", methods=["POST"])
def add_student():
    data = request.json

    required = ["student_no", "student_name", "major_id", "current_semester"]
    for f in required:
        if f not in data:
            return jsonify({"error": f"缺少字段 {f}"}), 400

    elective_courses = data.get("elective_courses", [])

    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            # 1️⃣ 插入 student
            cursor.execute("""
                INSERT INTO student
                (student_no, student_name, major_id, current_semester)
                VALUES (%s, %s, %s, %s)
            """, (
                data["student_no"],
                data["student_name"],
                data["major_id"],
                data["current_semester"]
            ))

            student_id = cursor.lastrowid

            # 2️⃣ 插入选修课（如果有）
            for course_name in elective_courses:
                # 查 course_id
                cursor.execute(
                    "SELECT course_id FROM course WHERE course_name = %s",
                    (course_name,)
                )
                course = cursor.fetchone()
                if not course:
                    continue

                cursor.execute("""
                    INSERT IGNORE INTO student_course
                    (student_id, course_id, semester_id, grade, passed)
                    VALUES (%s, %s, %s, %s, %s)
                """, (
                    student_id,
                    course["course_id"],
                    data["current_semester"],
                    None,
                    1
                ))

            conn.commit()

            return jsonify({
                "msg": "学生信息及选修课录入成功",
                "student_id": student_id
            })
    except Exception as e:
        conn.rollback()
        return jsonify({"error": str(e)}), 500
    finally:
        conn.close()
