from flask import Blueprint, request, jsonify
from db import get_connection

# 蓝图注册
elective_bp = Blueprint("elective", __name__)

@elective_bp.route("/stat")
def elective_stat():
    # 获取前端传入的学生姓名和课程类别
    student_name = request.args.get("student_name", "").strip()
    category_name = request.args.get("category_name", "").strip()

    if not student_name or not category_name:
        return jsonify({"error": "缺少 student_name 或 category_name"}), 400

    conn = get_connection()
    try:
        with conn.cursor() as cursor:
            print(f"[DEBUG] 查询学生: '{student_name}'")
            print(f"[DEBUG] 查询类别: '{category_name}'")

            # 1️⃣ 查询学生
            cursor.execute(
                "SELECT student_id, major_id FROM student WHERE student_name = %s",
                (student_name,)
            )
            student = cursor.fetchone()
            if not student:
                return jsonify({"error": f"学生 '{student_name}' 不存在"}), 404

            print("[DEBUG] student:", student)

            # 2️⃣ 查询课程类别（模糊匹配）
            cursor.execute(
                "SELECT category_id, category_name FROM course_category WHERE category_name LIKE %s",
                (f"%{category_name}%",)
            )
            category = cursor.fetchone()
            if not category:
                return jsonify({"error": f"课程类别 '{category_name}' 不存在"}), 404

            print("[DEBUG] category:", category)

            # 3️⃣ 模块学分要求
            cursor.execute("""
                SELECT required_credit
                FROM module_requirement
                WHERE major_id = %s AND category_id = %s
            """, (student["major_id"], category["category_id"]))
            req = cursor.fetchone()
            required_credit = float(req["required_credit"]) if req and req.get("required_credit") else 0

            # 4️⃣ 已修选修课（该类别）
            cursor.execute("""
                SELECT c.course_name, c.credits
                FROM student_course sc
                JOIN course c ON sc.course_id = c.course_id
                JOIN course_type ct ON c.type_id = ct.type_id
                WHERE sc.student_id = %s
                  AND c.category_id = %s
                  AND ct.type_name = '选修'
                  AND sc.passed = 1
            """, (student["student_id"], category["category_id"]))
            finished = cursor.fetchall() or []
            earned_credit = sum(float(c.get("credits", 0)) for c in finished)

            remaining_credit = max(0, required_credit - earned_credit)

            # 5️⃣ 推荐课程（该类别未修选修）
            cursor.execute("""
                SELECT c.course_name, c.credits
                FROM course c
                JOIN course_type ct ON c.type_id = ct.type_id
                WHERE c.category_id = %s
                  AND ct.type_name = '选修'
                  AND c.course_id NOT IN (
                      SELECT course_id FROM student_course WHERE student_id = %s
                  )
            """, (category["category_id"], student["student_id"]))
            recommend = cursor.fetchall() or []

            # 返回结果
            return jsonify({
                "category": category["category_name"],
                "required_credit": required_credit,
                "earned_credit": earned_credit,
                "remaining_credit": remaining_credit,
                "passed": earned_credit >= required_credit,
                "finished_courses": finished,
                "recommend_courses": recommend
            })

    except Exception as e:
        import traceback
        print("[ERROR] ", traceback.format_exc())
        return jsonify({"error": f"服务器内部错误: {str(e)}"}), 500

    finally:
        conn.close()
