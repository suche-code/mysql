-- DROP TABLE IF EXISTS student;

-- CREATE TABLE student (
--     student_id INT PRIMARY KEY AUTO_INCREMENT,
--     student_no VARCHAR(20) UNIQUE NOT NULL,
--     student_name VARCHAR(50) NOT NULL,
--     major_id INT NOT NULL,
--     current_semester INT NOT NULL,

--     FOREIGN KEY (major_id) REFERENCES major(major_id)
-- );
-- INSERT INTO student
-- (student_no, student_name, major_id, current_semester)
-- VALUES
-- ('20240001', '张三', 1, 3);
-- DROP TABLE IF EXISTS student_course;

-- CREATE TABLE student_course (
--     id INT PRIMARY KEY AUTO_INCREMENT,

--     student_id INT NOT NULL,
--     course_id INT NOT NULL,

--     semester_id INT NOT NULL,     -- 在第几学期修
--     grade DECIMAL(4,1),
--     passed BOOLEAN NOT NULL,

--     FOREIGN KEY (student_id) REFERENCES student(student_id),
--     FOREIGN KEY (course_id) REFERENCES course(course_id),
--     FOREIGN KEY (semester_id) REFERENCES semester(semester_id),

--     UNIQUE KEY uniq_student_course (student_id, course_id)
-- );
-- INSERT INTO student_course
-- (student_id, course_id, semester_id, grade, passed)
-- SELECT
--     1 AS student_id,
--     cs.course_id,
--     cs.semester_id,
--     85.0 AS grade,
--     1 AS passed
-- FROM course_semester cs
-- JOIN course c ON cs.course_id = c.course_id
-- WHERE cs.major_id = 1
--   AND cs.semester_id <= 3
--   AND c.type_id = 1;   -- 必修
-- INSERT INTO student_course
-- (student_id, course_id, semester_id, grade, passed)
-- SELECT
--     1,
--     course_id,
--     3,
--     88.0,
--     1
-- FROM course
-- WHERE course_name = '数据库系统原理';
SELECT
    c.course_name,
    c.credits,
    s.semester_name,
    sc.grade
FROM student_course sc
JOIN course c ON sc.course_id = c.course_id
JOIN semester s ON sc.semester_id = s.semester_id
WHERE sc.student_id = 1
ORDER BY sc.semester_id;

-- SELECT
--     IFNULL(SUM(c.credits),0) AS earned_credits
-- FROM student_course sc
-- JOIN course c ON sc.course_id = c.course_id
-- WHERE sc.student_id = 1
--   AND sc.passed = 1
--   AND c.category_id = 2
--   AND c.type_id = 2;
