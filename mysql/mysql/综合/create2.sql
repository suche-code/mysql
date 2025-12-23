-- use ai_plan;
-- INSERT INTO course
-- (course_code, course_name, course_en_name, credits, total_hours,
--  theory_hours, lab_hours, computer_hours, practice_hours,
--  category_id, type_id, remark)
-- VALUES
-- -- 通识必修
-- ('08G0000','高等数学 A1','Advanced Mathematics A1',5,80,80,0,0,0,1,1,NULL),
-- ('08G0008','线性代数 A','Linear Algebra A',3,48,48,0,0,0,1,1,NULL),
-- ('15G00--','形势与政策','Situation and Policy',2,64,64,0,0,0,1,1,NULL),
-- ('15G0020','思想道德与法治','Ideology, Morality and the Rule of Law',2,32,28,0,0,4,1,1,NULL),
-- ('16D02--','体育','Physical Education',4,144,144,0,0,0,1,1,NULL),
-- ('16G0011','军事理论','Military Theory',1,36,36,0,0,0,1,1,NULL),
-- ('30G00--','大学生职业发展与就业指导','Career Development and Employment Guidance',1,38,32,0,0,6,1,1,NULL),
-- ('08G0001','高等数学 A2','Advanced Mathematics A2',5,80,80,0,0,0,1,1,NULL),
-- ('08G0023','物理实验 A','Physics Experiment A',3,48,0,48,0,0,1,1,NULL),
-- ('08G0025','大学物理 A1','College Physics A1',3,48,48,0,0,0,1,1,NULL),
-- ('15G0003','中国近现代史纲要','Modern Chinese History',3,48,42,0,0,6,1,1,NULL),
-- ('15G0026','习近平新时代中国特色社会主义思想概论','Xi Jinping Thought',3,48,42,0,0,6,1,1,NULL),
-- ('30G0004','心理健康教育','Mental Health Education',2,32,22,10,0,0,1,1,NULL),
-- ('08G0020','大学物理 A2','College Physics A2',3,48,48,0,0,0,1,1,NULL),
-- ('15G0001','马克思主义基本原理','Basic Principles of Marxism',3,48,42,0,0,6,1,1,NULL),
-- ('15G0025','毛泽东思想和中国特色社会主义理论体系概论','Mao Zedong Thought',3,48,42,0,0,6,1,1,NULL),

-- -- 通识选修
-- ('11G0003','大学英语 1','College English 1',4,64,64,0,0,0,1,2,NULL),
-- ('11G0004','大学英语 2','College English 2',4,64,64,0,0,0,1,2,NULL),
-- ('11G0005','大学英语 3','College English 3',4,64,64,0,0,0,1,2,NULL),
-- ('11G0006','大学英语 4','College English 4',4,64,64,0,0,0,1,2,NULL),
-- ('11G0007','大学英语 5','College English 5',4,64,64,0,0,0,1,2,NULL),
-- ('11G0000','应用写作','Applied Writing',2,32,32,0,0,0,1,2,'限选'),
-- ('08G0011','概率论与数理统计 A','Probability Theory and Statistics',3,48,48,0,0,0,1,2,'限选'),
-- ('07G0000','工程经济与管理','Engineering Economics and Management',1.5,24,24,0,0,0,1,2,'限选'),
-- ('15G0021','党史','History of CPC',1,16,14,0,0,2,1,2,'限选'),
-- ('LANG-01','语言与跨文化沟通','Language and Cross-cultural Communication',2,32,32,0,0,0,1,2,NULL),
-- ('INNO-01','创新精神与创业教育','Innovation and Entrepreneurship',3,48,48,0,0,0,1,2,NULL),
-- ('ART-01','艺术鉴赏与审美体验','Art Appreciation',2,32,32,0,0,0,1,2,NULL);

-- INSERT INTO course
-- (course_code, course_name, course_en_name, credits, total_hours,
--  theory_hours, lab_hours, computer_hours, practice_hours,
--  category_id, type_id, remark)
-- VALUES
-- ('03M0020','高级语言程序设计','Advanced Programming Language',4,64,36,0,28,0,2,1,NULL),
-- ('03M0138','Python 程序设计','Python Programming',2,32,20,12,0,0,2,1,NULL),
-- ('01M0036','工程图学 C','Engineering Graphics C',3.5,56,38,8,10,0,2,2,'限选'),
-- ('03M0254','离散数学','Discrete Mathematics',2,32,32,0,0,0,2,2,'限选'),
-- ('03M0264','面向对象程序设计','Object-oriented Programming',2,32,24,0,8,0,2,2,'限选'),
-- ('03M0286','模拟电子线路分析','Analog Electronic Circuits Analysis',4,64,64,0,0,0,2,2,'限选'),
-- ('03M0030','算法与数据结构','Algorithm and Data Structures',3.5,56,40,0,16,0,2,2,'★核心'),
-- ('03M0226','数字系统设计基础','Digital System Design',3,48,36,12,0,0,2,2,'★核心'),
-- ('03M0005','信号与系统','Signal and System',3.5,56,56,0,0,0,2,2,'★核心'),
-- ('03M0278','人工智能导论','Introduction to AI',2,32,32,0,0,0,2,2,'★核心'),
-- ('03M0227','计算机系统基础','Computer Systems',3.5,56,44,0,12,0,2,2,NULL),
-- ('03M0280','人工智能数学基础','AI Mathematical Foundations',2,32,24,0,8,0,2,2,'★核心'),
-- ('03M0044','计算机体系结构','Computer Architecture',2.5,40,32,8,0,0,2,2,NULL),
-- ('03M0028','数据库系统原理','Principles of Database Systems',3,48,36,0,12,0,2,2,NULL),
-- ('03M0088','JAVA 程序设计','Java Programming',2,32,24,0,8,0,2,2,NULL),
-- ('03M0250','认知科学与脑科学','Cognitive Science and Brain Science',2,32,32,0,0,0,2,2,'▲双语'),
-- ('03M0281','量值传递与溯源','Value Transfer and Traceability',1,16,16,0,0,0,2,2,NULL),
-- ('03M0282','现代传感与检测技术','Modern Sensor and Detection Technology',2,32,24,8,0,0,2,2,NULL),
-- ('03M0125','数字信号处理','Digital Signal Processing',2,32,32,0,0,0,2,2,NULL),
-- ('03M0023','计算机操作系统','Operating Systems',3,48,36,0,12,0,2,2,NULL),
-- ('03M0224','人工智能伦理','AI Ethics',1,16,16,0,0,0,2,2,NULL),
-- ('03M0247','计算机网络原理','Computer Networks',3,48,36,12,0,0,2,2,NULL),
-- ('03M0248','自动控制原理','Automatic Control',2,32,24,8,0,0,2,2,NULL),
-- ('03M0259','大数据技术','Big Data Technology',2,32,20,0,12,0,2,2,NULL);

-- INSERT INTO course
-- (course_code, course_name, course_en_name, credits, total_hours,
--  theory_hours, lab_hours, computer_hours, practice_hours,
--  category_id, type_id, remark)
-- VALUES
-- -- 专业必修
-- ('03M0269','深度学习','Deep Learning',2,32,16,0,16,0,3,1,'★核心'),
-- ('03M0287','模式识别与计算机视觉','Pattern Recognition and Computer Vision',3,48,36,12,0,0,3,1,'★核心'),
-- ('03M0231','自然语言处理','Natural Language Processing',3,48,36,12,0,0,3,1,'★核心'),

-- -- 专业选修
-- ('03M0283','知识表示与处理','Knowledge Representation and Processing',2,32,24,0,8,0,3,2,'★核心'),
-- ('03M0290','智能感知系统设计','Intelligent Perception System Design',2,32,24,8,0,0,3,2,NULL),
-- ('03M0221','人工智能专业导引','AI Professional Guidance',1,16,16,0,0,0,3,2,NULL),
-- ('03M0241','机器人技术','Robot Technology',2,32,24,8,0,0,3,2,NULL),
-- ('03M0238','数据挖掘','Data Mining',2,32,24,8,0,0,3,2,'▲双语'),
-- ('03M0245','三维感知与测量技术','3D Perception and Measurement',2,32,24,8,0,0,3,2,NULL),
-- ('03M0294','大模型技术导论','Large Model Technology',2,32,32,0,0,0,3,2,NULL),
-- ('03M0239','智能搜索与推荐算法','Intelligent Search and Recommendation',2,32,24,0,8,0,3,2,NULL),
-- ('03M0243','数字孪生与仿真技术','Digital Twin and Simulation',2,32,24,8,0,0,3,2,NULL),
-- ('03M0289','智能语音处理','Intelligent Speech Processing',2,32,24,8,0,0,3,2,NULL),
-- ('03M0293','区块链技术原理及应用','Blockchain Technology',2,32,32,0,0,0,3,2,NULL),
-- ('03M0184','移动终端软件开发','Mobile App Development',3,48,32,0,16,0,3,2,NULL),
-- ('03M0288','医学影像智能处理与分析','Medical Image AI',2,32,24,0,8,0,3,2,'▲双语');


-- INSERT INTO course
-- (course_code, course_name, course_en_name, credits,
--  category_id, type_id)
-- VALUES
-- ('16G0010','军训','Military Training',1,4,1),
-- ('03P0065','人工智能创新实践 1','AI Innovation Practice 1',1,4,1),
-- ('03P0066','人工智能创新实践 2','AI Innovation Practice 2',1,4,1),
-- ('17G0011','工程训练 D','Engineering Training D',2,4,1),
-- ('03P0067','人工智能创新实践 3','AI Innovation Practice 3',1,4,1),
-- ('03P0055','深度学习应用实践','Deep Learning Practice',2,4,1),
-- ('03P0068','人工智能创新实践 4','AI Innovation Practice 4',1,4,1),
-- ('17G0004','电子实习 A','Electronic Practice A',3,4,1),
-- ('30G0010','思想政治理论课实践 1','Ideological Practice 1',1,4,1),
-- ('03P0063','智能感知系统综合实践','Intelligent Perception Practice',2,4,1),
-- ('03P0054','专业实习','Professional Practice',4,4,1),
-- ('03P0050','毕业设计','Graduation Design',12,4,1),
-- ('30G0019','思想政治理论课实践 2','Ideological Practice 2',1,4,1),

-- ('30S0000','社会实践','Social Practice',1.5,5,1),
-- ('30S0001','创新创业实践','Innovation Entrepreneurship Practice',1.5,5,1);



#####
-- USE ai_plan;

-- -- ===============================
-- -- 第 1 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 1, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '08G0000','08G0008','15G00--','15G0020',
--     '16D02--','16G0011','30G00--',
--     '03M0020','03M0138'
-- );

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 1, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '11G0003','11G0004','11G0005','11G0006',
--     '11G0000','LANG-01','ART-01'
-- );

-- -- ===============================
-- -- 第 2 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 2, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '08G0001','08G0023','08G0025',
--     '15G0003','15G0026','30G0004'
-- );

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 2, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '01M0036','03M0254','03M0264','03M0286'
-- );

-- -- ===============================
-- -- 第 3 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 3, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '08G0020','15G0001',
--     '03M0030','03M0226','03M0005',
--     '03M0278','03M0028','03M0088'
-- );

-- -- ===============================
-- -- 第 4 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 4, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '15G0025','03M0269'
-- );

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 4, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '03M0227','03M0280','03M0250',
--     '03M0281','03M0282','03M0241'
-- );

-- -- ===============================
-- -- 第 5 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 5, 1, '必修'
-- FROM course
-- WHERE course_code = '03M0287';

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 5, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '03M0283','03M0290','03M0238',
--     '03M0245','03M0294','03M0044'
-- );

-- -- ===============================
-- -- 第 6 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 6, 1, '必修'
-- FROM course
-- WHERE course_code = '03M0231';

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 6, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '03M0239','03M0243','03M0289',
--     '03M0293','03M0023','03M0224',
--     '03M0247','03M0248'
-- );

-- -- ===============================
-- -- 第 7 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 7, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '03P0054','30S0000'
-- );

-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 7, 1, '选修'
-- FROM course
-- WHERE course_code IN (
--     '03M0184','03M0288','03M0259'
-- );

-- -- ===============================
-- -- 第 8 学期
-- -- ===============================
-- INSERT INTO course_semester
-- (course_id, course_name, semester_id, major_id, course_nature)
-- SELECT course_id, course_name, 8, 1, '必修'
-- FROM course
-- WHERE course_code IN (
--     '03P0050','30S0001'
-- );


