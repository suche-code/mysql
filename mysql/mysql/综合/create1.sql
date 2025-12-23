-- DROP DATABASE IF EXISTS ai_plan;
-- CREATE DATABASE ai_plan DEFAULT CHARSET utf8mb4;
-- USE ai_plan;

-- CREATE TABLE major (
--     major_id INT PRIMARY KEY AUTO_INCREMENT,
--     major_name VARCHAR(100) NOT NULL
-- );

-- INSERT INTO major (major_name)
-- VALUES ('人工智能');

-- CREATE TABLE course_category (
--     category_id INT PRIMARY KEY AUTO_INCREMENT,
--     category_name VARCHAR(50) NOT NULL
-- );

-- INSERT INTO course_category (category_name) VALUES
-- ('通识教育课'),
-- ('学科基础课'),
-- ('专业教育课'),
-- ('集中实践环节'),
-- ('第二课堂');

-- CREATE TABLE course_type (
--     type_id INT PRIMARY KEY AUTO_INCREMENT,
--     type_name VARCHAR(20) NOT NULL
-- );

-- INSERT INTO course_type (type_name)
-- VALUES ('必修'), ('选修');

-- CREATE TABLE semester (
--     semester_id INT PRIMARY KEY AUTO_INCREMENT,
--     semester_name VARCHAR(20) NOT NULL
-- );

-- INSERT INTO semester (semester_name) VALUES
-- ('第1学期'),('第2学期'),('第3学期'),('第4学期'),
-- ('第5学期'),('第6学期'),('第7学期'),('第8学期');

-- CREATE TABLE course (
--     course_id INT PRIMARY KEY AUTO_INCREMENT,
--     course_code VARCHAR(20) NOT NULL,
--     course_name VARCHAR(100) NOT NULL,
--     course_en_name VARCHAR(150),
--     credits DECIMAL(3,1),
--     total_hours INT,
--     theory_hours INT,
--     lab_hours INT,
--     computer_hours INT,
--     practice_hours INT,
--     category_id INT,
--     type_id INT,
--     remark VARCHAR(50),

--     FOREIGN KEY (category_id) REFERENCES course_category(category_id),
--     FOREIGN KEY (type_id) REFERENCES course_type(type_id)
-- );


-- -- ===============================
-- -- 1. 删除旧表（如果存在）
-- -- ===============================
-- DROP TABLE IF EXISTS course_semester;

-- -- ===============================
-- -- 2. 重新创建 course_semester 表
-- -- ===============================
-- CREATE TABLE course_semester (
--     id INT PRIMARY KEY AUTO_INCREMENT,

--     course_id INT NOT NULL,
--     course_name VARCHAR(200) NOT NULL,

--     semester_id INT NOT NULL,
--     major_id INT NOT NULL,
--     course_nature VARCHAR(10) NOT NULL,

--     CONSTRAINT fk_cs_course
--         FOREIGN KEY (course_id) REFERENCES course(course_id),
--     CONSTRAINT fk_cs_semester
--         FOREIGN KEY (semester_id) REFERENCES semester(semester_id),
--     CONSTRAINT fk_cs_major
--         FOREIGN KEY (major_id) REFERENCES major(major_id),

--     UNIQUE KEY uniq_course_semester (course_id, semester_id, major_id)
-- );

-- -- 默认：major_id = 1（2024级人工智能）
-- -- semester_id = 1 ~ 8


-- DROP TABLE IF EXISTS module_requirement;

-- CREATE TABLE module_requirement (
--     requirement_id INT PRIMARY KEY AUTO_INCREMENT,

--     major_id INT NOT NULL,                -- 专业
--     category_id INT NOT NULL,             -- 课程模块

--     requirement_type ENUM(
--         'ALL_REQUIRED',                   -- 全部必修
--         'PART_REQUIRED_PLUS_CREDIT'       -- 必修 + 选修学分
--     ) NOT NULL,

--     required_credit DECIMAL(4,1) NULL,    -- 仅当 PART_REQUIRED 时有效
--     description VARCHAR(300),

--     FOREIGN KEY (major_id) REFERENCES major(major_id),
--     FOREIGN KEY (category_id) REFERENCES course_category(category_id),

--     UNIQUE KEY uniq_major_category (major_id, category_id)
-- );
-- INSERT INTO module_requirement
-- (major_id, category_id, requirement_type, required_credit, description)
-- VALUES
-- (1, 1, 'ALL_REQUIRED', NULL,
--  '通识教育课程为必修课程，须全部修读并通过'),

-- (1, 2, 'PART_REQUIRED_PLUS_CREDIT', 5,
--  '学科基础课中规定的必修课程须全部修读，其余课程为选修，累计修满不少于 5 学分'),

-- (1, 3, 'PART_REQUIRED_PLUS_CREDIT', 5,
--  '专业教育课程中规定的必修课程须全部修读，其余专业方向课程为选修，累计修满不少于 5 学分'),

-- (1, 4, 'ALL_REQUIRED', NULL,
--  '集中实践环节课程为必修，须全部完成'),

-- (1, 5, 'ALL_REQUIRED', NULL,
--  '第二课堂实践为必修，须完成规定学分');

select * from module_requirement;