-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/queries/03_aggregations.sql
-- CONCEPTS: GROUP BY, aggregate functions (COUNT, SUM, AVG, MIN, MAX), HAVING
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 3.1: Cumulative Student Academic GPA & Performance Summary
-- Purpose: Aggregate each student's complete assessment track record.
-- Aggregations:
--   - COUNT(m.mark_id): Total examinations completed.
--   - SUM(m.marks_obtained): Total marks scored.
--   - AVG(m.marks_obtained): Overall grade point percentage.
--   - MIN/MAX: Performance spread (lowest and highest scores achieved).
-- --------------------------------------------------------------------
SELECT 
    s.roll_number,
    s.first_name || ' ' || s.last_name AS student_name,
    d.dept_code,
    COUNT(m.mark_id) AS total_exams_taken,
    ROUND(SUM(m.marks_obtained), 2) AS aggregate_score,
    ROUND(AVG(m.marks_obtained), 2) AS average_percentage,
    ROUND(MIN(m.marks_obtained), 2) AS lowest_mark,
    ROUND(MAX(m.marks_obtained), 2) AS highest_mark
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.roll_number, s.first_name, s.last_name, d.dept_code
ORDER BY average_percentage DESC;

-- --------------------------------------------------------------------
-- QUERY 3.2: Department-Level Academic Benchmarking
-- Purpose: Compare average performance and top scores across academic departments.
-- Grouping: GROUP BY d.dept_id, d.dept_code, d.dept_name
-- --------------------------------------------------------------------
SELECT 
    d.dept_code,
    d.dept_name,
    COUNT(DISTINCT s.student_id) AS total_enrolled_students,
    COUNT(m.mark_id) AS total_tests_evaluated,
    ROUND(AVG(m.marks_obtained), 2) AS department_avg_score,
    ROUND(MAX(m.marks_obtained), 2) AS department_top_score
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
JOIN marks m ON s.student_id = m.student_id
GROUP BY d.dept_id, d.dept_code, d.dept_name
ORDER BY department_avg_score DESC;

-- --------------------------------------------------------------------
-- QUERY 3.3: Identifying High-Difficulty Subjects via HAVING
-- Purpose: Detect subjects where student cohort average falls below 80%.
-- Technical Note:
--   - WHERE filters raw individual rows before grouping.
--   - HAVING filters aggregated group metrics (AVG(m.marks_obtained) < 80.0)
--     after GROUP BY has computed the subject-level means.
-- --------------------------------------------------------------------
SELECT 
    sub.subject_code,
    sub.subject_name,
    COUNT(m.mark_id) AS evaluations_count,
    ROUND(AVG(m.marks_obtained), 2) AS average_score,
    ROUND(MIN(m.marks_obtained), 2) AS min_score,
    ROUND(MAX(m.marks_obtained), 2) AS max_score
FROM subjects sub
JOIN marks m ON sub.subject_id = m.subject_id
GROUP BY sub.subject_id, sub.subject_code, sub.subject_name
HAVING AVG(m.marks_obtained) < 80.0
ORDER BY average_score ASC;
