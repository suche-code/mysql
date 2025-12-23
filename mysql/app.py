from flask import Flask, render_template
from flask_cors import CORS

# ===== 导入各个功能模块 =====
from routes.course import course_bp
from routes.student_info import student_info_bp
from routes.student_course import student_course_bp
from routes.major_course import major_course_bp
from routes.student_required import student_required_bp
from routes.module_check import module_check_bp
from routes.elective_advice import elective_bp

def create_app():
    app = Flask(
        __name__,
        template_folder="templates",
        static_folder="static"
    )

    # 允许前端 JS 访问后端接口
    CORS(app)

    # 解决中文 JSON 显示为 \uXXXX 的问题
    app.config["JSON_AS_ASCII"] = False

    # ===============================
    # 注册蓝图（后端接口）
    # ===============================

    # 1️⃣ 培养方案视角：某学期课程
    app.register_blueprint(course_bp, url_prefix="/course")

    # 2️⃣ 学生信息管理（录入 / 查询）
    app.register_blueprint(student_info_bp, url_prefix="/student")

    # 3️⃣ 学生已修课程（student_course）
    app.register_blueprint(student_course_bp, url_prefix="/student-course")

    # 4️⃣ 专业维度：该专业所有应修课程
    app.register_blueprint(major_course_bp, url_prefix="/major")

    # 5️⃣ 学生必修完成情况
    app.register_blueprint(student_required_bp, url_prefix="/student-required")

    # 6️⃣ 模块（学科基础 / 专业教育）学分达标检查
    app.register_blueprint(module_check_bp, url_prefix="/module")

    # 7️⃣ 选修学分不足 → 智能推荐课程
    app.register_blueprint(elective_bp, url_prefix="/elective")

    # ===============================
    # 前端页面入口
    # ===============================
    @app.route("/")
    def index():
        return render_template("index.html")

    return app


# ===============================
# 启动入口
# ===============================
if __name__ == "__main__":
    app = create_app()
    app.run(debug=True)
