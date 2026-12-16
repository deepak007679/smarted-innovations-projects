"""
====================================================================
PROJECT: Student Performance SQL Tracker
MODULE: app/tracker.py
PURPOSE: Interactive Command-Line Interface (CLI) & Academic Reporting Tool.
         Executes analytical SQL queries and renders clean ASCII tables.
AUTHOR: Deepak R
====================================================================
"""

import sys
import argparse
from tabulate import tabulate
from app.database import init_database, execute_query

def print_table(rows, title: str):
    """
    Utility function to format and print a query result set using ASCII grid tables.
    Extracts column headers from sqlite3.Row keys and maps data cleanly.
    """
    print(f"\n{'='*75}\n  {title}\n{'='*75}")
    if not rows:
        print("  No records found.")
        return
    headers = [col.upper().replace('_', ' ') for col in rows[0].keys()]
    data = [[row[col] for col in rows[0].keys()] for row in rows]
    print(tabulate(data, headers=headers, tablefmt="grid"))

def report_top_performers():
    """
    QUERY 1: Institutional Merit Ranking (Top 10 Students)
    Employs a Common Table Expression (CTE) and the DENSE_RANK() window function
    to assign consecutive rank numbers based on cumulative GPA percentage.
    """
    sql = """
    WITH StudentTotals AS (
        SELECT 
            s.roll_number,
            s.first_name || ' ' || s.last_name AS student_name,
            d.dept_code,
            ROUND(AVG(m.marks_obtained), 2) AS gpa_percentage,
            SUM(m.marks_obtained) AS total_score
        FROM students s
        JOIN departments d ON s.dept_id = d.dept_id
        JOIN marks m ON s.student_id = m.student_id
        GROUP BY s.student_id, s.roll_number, student_name, d.dept_code
    )
    SELECT 
        DENSE_RANK() OVER (ORDER BY gpa_percentage DESC) AS rank,
        roll_number,
        student_name,
        dept_code,
        gpa_percentage,
        total_score
    FROM StudentTotals
    LIMIT 10;
    """
    rows = execute_query(sql)
    print_table(rows, "TOP 10 OVERALL PERFORMERS (DENSE_RANK)")

def report_subject_trends():
    """
    QUERY 2: Subject-Wise Performance & Pass Rate Analytics
    Aggregates student marks per course, computing passing counts (>= 50%),
    failure counts, overall pass percentage, and mean scores.
    """
    sql = """
    SELECT 
        sub.subject_code,
        sub.subject_name,
        COUNT(m.mark_id) AS students_evaluated,
        SUM(CASE WHEN m.marks_obtained >= 50.0 THEN 1 ELSE 0 END) AS passed,
        SUM(CASE WHEN m.marks_obtained < 50.0 THEN 1 ELSE 0 END) AS failed,
        ROUND((SUM(CASE WHEN m.marks_obtained >= 50.0 THEN 1 ELSE 0 END) * 100.0) / COUNT(m.mark_id), 1) AS pass_pct,
        ROUND(AVG(m.marks_obtained), 2) AS avg_mark,
        ROUND(MIN(m.marks_obtained), 2) AS min_mark,
        ROUND(MAX(m.marks_obtained), 2) AS max_mark
    FROM subjects sub
    JOIN marks m ON sub.subject_id = m.subject_id
    GROUP BY sub.subject_id, sub.subject_code, sub.subject_name
    ORDER BY pass_pct ASC, avg_mark ASC;
    """
    rows = execute_query(sql)
    print_table(rows, "SUBJECT-WISE PERFORMANCE TRENDS & PASS RATES")

def report_subject_toppers():
    """
    QUERY 3: Subject Toppers per Exam Term
    Uses PARTITION BY sub.subject_id, m.exam_id to segregate ranking calculations
    per course and exam term, isolating the #1 student in each subject.
    """
    sql = """
    WITH SubjectRankings AS (
        SELECT 
            sub.subject_code,
            sub.subject_name,
            s.roll_number,
            s.first_name || ' ' || s.last_name AS student_name,
            e.exam_type,
            m.marks_obtained,
            DENSE_RANK() OVER (
                PARTITION BY sub.subject_id, m.exam_id 
                ORDER BY m.marks_obtained DESC
            ) as rank_in_subject
        FROM marks m
        JOIN subjects sub ON m.subject_id = sub.subject_id
        JOIN students s ON m.student_id = s.student_id
        JOIN exams e ON m.exam_id = e.exam_id
    )
    SELECT 
        subject_code,
        subject_name,
        exam_type,
        roll_number,
        student_name,
        marks_obtained AS top_score
    FROM SubjectRankings
    WHERE rank_in_subject = 1
    ORDER BY subject_code, exam_type;
    """
    rows = execute_query(sql)
    print_table(rows, "SUBJECT TOPPERS (RANK #1 PER SUBJECT & EXAM)")

def report_department_summary():
    """
    QUERY 4: Department-Level Academic Comparisons
    Evaluates enrollment sizes, total tests administered, mean scores,
    and highest individual scores across academic departments.
    """
    sql = """
    SELECT 
        d.dept_code,
        d.dept_name,
        COUNT(DISTINCT s.student_id) AS enrolled_students,
        COUNT(m.mark_id) AS exams_graded,
        ROUND(AVG(m.marks_obtained), 2) AS avg_score,
        ROUND(MAX(m.marks_obtained), 2) AS top_score
    FROM departments d
    JOIN students s ON d.dept_id = s.dept_id
    JOIN marks m ON s.student_id = m.student_id
    GROUP BY d.dept_id, d.dept_code, d.dept_name
    ORDER BY avg_score DESC;
    """
    rows = execute_query(sql)
    print_table(rows, "DEPARTMENT-WISE PERFORMANCE COMPARISON")

def report_student_transcript(roll_number: str):
    """
    QUERY 5: Individual Student Academic Transcript
    Constructs a complete term-by-term assessment history with dynamic
    letter grade classifications (A+, A, B, C, F) and pass/fail indicators.
    """
    sql = """
    SELECT 
        s.roll_number,
        s.first_name || ' ' || s.last_name AS student_name,
        sub.subject_code,
        sub.subject_name,
        e.exam_name,
        m.marks_obtained,
        m.max_marks,
        CASE 
            WHEN m.marks_obtained >= 90 THEN 'A+'
            WHEN m.marks_obtained >= 80 THEN 'A'
            WHEN m.marks_obtained >= 70 THEN 'B'
            WHEN m.marks_obtained >= 50 THEN 'C'
            ELSE 'F'
        END AS grade,
        CASE 
            WHEN m.marks_obtained >= 50 THEN 'PASS'
            ELSE 'FAIL'
        END AS result
    FROM marks m
    JOIN students s ON m.student_id = s.student_id
    JOIN subjects sub ON m.subject_id = sub.subject_id
    JOIN exams e ON m.exam_id = e.exam_id
    WHERE s.roll_number = ?
    ORDER BY e.exam_id, sub.subject_code;
    """
    rows = execute_query(sql, (roll_number,))
    print_table(rows, f"TRANSCRIPT FOR ROLL NUMBER: {roll_number}")

def main():
    parser = argparse.ArgumentParser(description="Student Performance SQL Tracker CLI")
    parser.add_argument("--init", action="store_true", help="Initialize and seed SQLite database")
    parser.add_argument("--report", choices=["top-performers", "subject-trends", "subject-toppers", "department-summary"], help="Run specific analytics report")
    parser.add_argument("--transcript", type=str, help="Print academic transcript for a student roll number (e.g. 25ETCS002)")

    args = parser.parse_args()

    if args.init:
        init_database()
        return

    if args.report == "top-performers":
        report_top_performers()
    elif args.report == "subject-trends":
        report_subject_trends()
    elif args.report == "subject-toppers":
        report_subject_toppers()
    elif args.report == "department-summary":
        report_department_summary()
    elif args.transcript:
        report_student_transcript(args.transcript)
    else:
        print("\n=== Running Complete Performance Evaluation Suite ===")
        report_top_performers()
        report_subject_trends()
        report_department_summary()

if __name__ == "__main__":
    main()
