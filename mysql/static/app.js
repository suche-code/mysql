// =======================
// 学生信息录入（含选修课）
// =======================
function addStudent() {
    const electiveInput = document.getElementById("elective_courses").value;

    // 把“数据库系统原理, JAVA 程序设计”
    // 变成数组
    const electiveCourses = electiveInput
        ? electiveInput.split(",").map(c => c.trim()).filter(c => c)
        : [];

    fetch("/student/add", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify({
            student_no: document.getElementById("student_no").value,
            student_name: document.getElementById("student_name").value,
            major_id: document.getElementById("major_id").value,
            current_semester: document.getElementById("current_semester").value,
            elective_courses: electiveCourses   // ⭐新增
        })
    })
    .then(res => res.json())
    .then(data => {
        document.getElementById("student_msg").innerText =
            data.msg || data.error;
    })
    .catch(err => {
        console.error(err);
        alert("提交失败，请检查后端");
    });
}

// 查询某学期课程
function loadSemesterCourses() {
    const sid = document.getElementById("semester_id").value;
    fetch(`/course/semester/${sid}`)
    .then(res => res.json())
    .then(data => renderTable("semester_table", data,
        ["course_name","category_name","credits","course_nature"]));
}

// 查询专业课程
function loadMajorCourses() {
    const mid = document.getElementById("major_query_id").value;
    fetch(`/major/${mid}/courses`)
    .then(res => res.json())
    .then(data => renderTable("major_table", data,
        ["course_name","category_name","credits","course_nature"]));
}

// 查询必修课
function loadRequiredCourses() {
    const name = document.getElementById("student_required_name").value.trim();

    if (!name) {
        alert("请输入学生姓名");
        return;
    }

    fetch(`/student-required/by-name/${encodeURIComponent(name)}`)
        .then(res => res.json())
        .then(data => {
            if (data.length === 0) {
                document.getElementById("required_table").innerHTML =
                    "<tr><td>暂无数据</td></tr>";
                return;
            }

            renderTable(
                "required_table",
                data,
                ["student_name", "course_name", "credits", "semester_id"]
            );
        })
        .catch(err => {
            console.error(err);
            alert("查询失败，请检查后端接口");
        });
}


function loadElectiveStat() {
    const studentName = document.getElementById("elective_student_name").value.trim();
    const categoryName = document.getElementById("elective_category_name").value.trim();

    if (!studentName || !categoryName) {
        alert("请输入学生姓名和选修课类别");
        return;
    }

    fetch(`/elective/stat?student_name=${encodeURIComponent(studentName)}&category_name=${encodeURIComponent(categoryName)}`)
        .then(res => res.json())
        .then(data => {
            if (data.error) {
                elective_result.innerHTML = `<p class="error">${data.error}</p>`;
                return;
            }

            let html = `
                <p>模块类别：<b>${data.category}</b></p>
                <p>要求选修学分：<b>${data.required_credit}</b></p>
                <p>已修选修学分：<b>${data.earned_credit}</b></p>
                <p>还差学分：<b>${data.remaining_credit}</b></p>
                <p>是否达标：<b>${data.passed ? "✅ 已达标" : "❌ 未达标"}</b></p>

                <h4>📘 已修选修课</h4>
            `;

            if (data.finished_courses.length === 0) {
                html += "<p>暂无</p>";
            } else {
                data.finished_courses.forEach(c => {
                    html += `<p>${c.course_name}（${c.credits} 学分）</p>`;
                });
            }

            html += "<h4>⭐ 推荐课程</h4>";

            if (data.recommend_courses.length === 0) {
                html += "<p>暂无可推荐课程</p>";
            } else {
                data.recommend_courses.forEach(c => {
                    html += `<p>${c.course_name}（${c.credits} 学分）</p>`;
                });
            }

            elective_result.innerHTML = html;
        })
        .catch(err => {
            console.error(err);
            alert("请求失败，请检查后端");
        });
}


// 通用表格渲染
function renderTable(id, data, fields) {
    const table = document.getElementById(id);
    table.innerHTML = "";

    if (data.length === 0) {
        table.innerHTML = "<tr><td>暂无数据</td></tr>";
        return;
    }

    let head = "<tr>" + fields.map(f => `<th>${f}</th>`).join("") + "</tr>";
    table.innerHTML += head;

    data.forEach(row => {
        let tr = "<tr>";
        fields.forEach(f => tr += `<td>${row[f] ?? ""}</td>`);
        tr += "</tr>";
        table.innerHTML += tr;
    });
}
// =======================
// 录入已修选修课
// =======================
function addElectiveCourse() {
    fetch("/student-course/add-elective", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify({
            student_name: document.getElementById("elective_input_student").value,
            course_name: document.getElementById("elective_input_course").value,
            semester_id: document.getElementById("elective_input_semester").value
        })
    })
    .then(res => res.json())
    .then(data => {
        document.getElementById("elective_input_msg").innerText =
            data.msg || data.error;
    });
}
