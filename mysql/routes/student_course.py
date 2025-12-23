from flask import Blueprint, request, jsonify
from db import get_connection

student_course_bp = Blueprint("student_course", __name__)

# ===============================
# 学生录入已修选修课
# ===============================
@student_course_bp.route("/add-elective", methods=["POST"])
def add_elective_course():
    data = request.json

    required_fields = ["student_name", "course_name", "semester_id"]
    for f in required_fields:
        if f not in data:
            return jsonify({"error": f"缺少字段 {f}"}), 400

    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            # 1️⃣ 查 student_id
            cursor.execute(
                "SELECT student_id FROM student WHERE student_name = %s",
                (data["student_name"],)
            )
            stu = cursor.fetchone()
            if not stu:
                return jsonify({"error": "学生不存在"}), 404

            # 2️⃣ 查 course_id
            cursor.execute(
                "SELECT course_id FROM course WHERE course_name = %s",
                (data["course_name"],)
            )
            course = cursor.fetchone()
            if not course:
                return jsonify({"error": "课程不存在"}), 404

            # 3️⃣ 插入 student_course（选修）
            cursor.execute("""
                INSERT IGNORE INTO student_course
                (student_id, course_id, semester_id, grade, passed)
                VALUES (%s, %s, %s, %s, %s)
            """, (
                stu["student_id"],
                course["course_id"],
                data["semester_id"],
                data.get("grade", None),
                1
            ))

            conn.commit()

            return jsonify({"msg": "选修课录入成功"})
    finally:
        conn.close()
