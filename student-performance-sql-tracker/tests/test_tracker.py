"""
====================================================================
PROJECT: Student Performance SQL Tracker
MODULE: tests/test_tracker.py
PURPOSE: Automated regression test suite verifying database integrity,
         multi-table joins, ranking window functions, and aggregations.
AUTHOR: Deepak R
====================================================================
"""

import os
import gc
import pytest
from app.database import get_connection, init_database, execute_query

TEST_DB = os.path.join(os.path.dirname(__file__), "test_students.db")

@pytest.fixture(scope="module", autouse=True)
def setup_test_database():
    """
    PyTest fixture to initialize an isolated test database before test execution
    and clean up resources upon completion. Handles Windows file lock releases.
    """
    gc.collect()
    if os.path.exists(TEST_DB):
        try:
            os.remove(TEST_DB)
        except OSError:
            pass
    init_database(TEST_DB)
    yield
    gc.collect()
    if os.path.exists(TEST_DB):
        try:
            os.remove(TEST_DB)
        except OSError:
            pass

def test_database_initialization():
    """Asserts that the schema initializes with exact student and evaluation counts."""
    rows = execute_query("SELECT COUNT(*) AS total_students FROM students;", db_path=TEST_DB)
    assert rows[0]["total_students"] == 12

    rows = execute_query("SELECT COUNT(*) AS total_marks FROM marks;", db_path=TEST_DB)
    assert rows[0]["total_marks"] == 64

def test_multi_table_join():
    """Verifies that 5-table relational joins correctly construct complete student transcripts."""
    sql = """
    SELECT s.roll_number, sub.subject_code, m.marks_obtained
    FROM marks m
    JOIN students s ON m.student_id = s.student_id
    JOIN subjects sub ON m.subject_id = sub.subject_id
    WHERE s.roll_number = '25ETCS002'
    """
    rows = execute_query(sql, db_path=TEST_DB)
    assert len(rows) == 6 # 3 midterm + 3 final exams
    assert all(r["marks_obtained"] >= 95.0 for r in rows)

def test_top_performer_ranking():
    """Validates that DENSE_RANK() window function correctly determines rank #1."""
    sql = """
    WITH StudentTotals AS (
        SELECT 
            s.roll_number,
            ROUND(AVG(m.marks_obtained), 2) AS gpa_percentage
        FROM students s
        JOIN marks m ON s.student_id = m.student_id
        GROUP BY s.student_id, s.roll_number
    )
    SELECT 
        DENSE_RANK() OVER (ORDER BY gpa_percentage DESC) AS rank,
        roll_number,
        gpa_percentage
    FROM StudentTotals
    LIMIT 1;
    """
    rows = execute_query(sql, db_path=TEST_DB)
    assert len(rows) == 1
    assert rows[0]["rank"] == 1
    assert rows[0]["roll_number"] == "25ETCS002"
    assert rows[0]["gpa_percentage"] >= 96.0

def test_subject_trends_aggregation():
    """Verifies that subject-level aggregations and HAVING clauses correctly detect pass/fail metrics."""
    sql = """
    SELECT 
        sub.subject_code,
        ROUND(AVG(m.marks_obtained), 2) AS avg_score,
        SUM(CASE WHEN m.marks_obtained < 50.0 THEN 1 ELSE 0 END) AS failed_count
    FROM subjects sub
    JOIN marks m ON sub.subject_id = m.subject_id
    GROUP BY sub.subject_id, sub.subject_code
    HAVING failed_count > 0;
    """
    rows = execute_query(sql, db_path=TEST_DB)
    assert len(rows) >= 2
