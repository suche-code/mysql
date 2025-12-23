#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
一键把 2024_ai.pdf 里的课程信息抽出来并写进 MySQL
全程不需要你手动建库建表
"""

import fitz  # PyMuPDF
import pymysql
import re
import sys

# ---------- 1. 连接参数 ----------
DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3306,
    'user': 'root',
    'password': '',      # 如果你的 root 有密码，改成你的
    'charset': 'utf8mb4'
}
DATABASE = 'ai_curriculum'

# ---------- 2. 拿到连接 ----------
def get_conn():
    try:
        conn = pymysql.connect(**DB_CONFIG)
        return conn
    except pymysql.Error as e:
        print(f'❌ 数据库连接失败：{e}')
        sys.exit(1)

# ---------- 3. 建库 + 建表 ----------
def init_db_and_table(cursor):
    cursor.execute(f'CREATE DATABASE IF NOT EXISTS {DATABASE} CHARACTER SET utf8mb4')
    cursor.execute(f'USE {DATABASE}')
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS Course (
            course_id   VARCHAR(20) PRIMARY KEY,
            name        VARCHAR(100),
            english_name VARCHAR(100) DEFAULT '',
            credit      FLOAT,
            hours       INT,
            semester    INT,
            category    VARCHAR(50),
            is_core     BOOLEAN
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ''')

# ---------- 4. 从 PDF 里抓课程 ----------
def extract_courses(path):
    doc = fitz.open(path)
    text = ''.join(page.get_text() for page in doc)
    doc.close()

    courses = []
    # 匹配教学进程计划表里一行课程信息
    # 例：★机器学习 03M0222 3.0 48 32 16 是 0 0 3
    pat = re.compile(
        r'★?(.*?)\s+(03M\d{4})\s+(\d+\.\d)\s+(\d+)\s+(\d+)\s+(\d+)\s+(是|否)\s+\d+\s+\d+\s+(\d+)'
    )
    for m in pat.finditer(text):
        name     = m.group(1).strip()
        code     = m.group(2)
        credit   = float(m.group(3))
        hours    = int(m.group(4))
        semester = int(m.group(8))
        is_core  = (m.group(7) == '是')
        courses.append({
            'course_id': code,
            'name': name,
            'english_name': '',
            'credit': credit,
            'hours': hours,
            'semester': semester,
            'category': '专业核心课' if is_core else '选修课',
            'is_core': is_core
        })
    return courses

# ---------- 5. 插数据 ----------
def insert_courses(cursor, courses):
    sql = '''
        INSERT IGNORE INTO Course
        (course_id, name, english_name, credit, hours, semester, category, is_core)
        VALUES (%(course_id)s, %(name)s, %(english_name)s, %(credit)s,
                %(hours)s, %(semester)s, %(category)s, %(is_core)s)
    '''
    cursor.executemany(sql, courses)

# ---------- 6. 主函数 ----------
def main():
    courses = extract_courses(r'C:\Users\suche\Desktop\mysql\2024_ai.pdf')
    if not courses:
        print('⚠️ 没有在 PDF 里解析到任何课程，请检查文件路径或正则规则')
        return

    conn = get_conn()
    try:
        with conn.cursor() as cur:
            init_db_and_table(cur)
            insert_courses(cur, courses)
        conn.commit()
        print(f'✅ 成功写入 {len(courses)} 门课程到数据库 {DATABASE}.Course')
    except pymysql.Error as db_e:
        conn.rollback()
        print(f'❌ 数据库错误：{db_e}')
    finally:
        conn.close()

if __name__ == '__main__':
    main()