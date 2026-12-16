-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/queries/02_joins.sql
-- CONCEPTS: Multi-table relational INNER JOINs, table aliases, composite sorting
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 2.1: Master Student Exam Gradebook (5-Table INNER JOIN)
-- Purpose: Consolidate comprehensive exam marks with complete context:
--          Student Name, Department, Subject Code, Subject Name, and Exam Term.
-- Relational Path:
--   marks (m)
--     JOIN students (s)     ON m.student_id = s.student_id
--     JOIN departments (d)  ON s.dept_id    = d.dept_id
--     JOIN subjects (sub)   ON m.subject_id = sub.subject_id
--     JOIN exams (e)        ON m.exam_id    = e.exam_id
-- --------------------------------------------------------------------
SELECT 
    s.roll_number,
    s.first_name || ' ' || s.last_name AS student_name,
    d.dept_code,
    sub.subject_code,
    sub.subject_name,
    e.exam_name,
    m.marks_obtained,
    m.max_marks,
    ROUND((m.marks_obtained / m.max_marks) * 100, 1) AS percentage,
    m.exam_date
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN departments d ON s.dept_id = d.dept_id
JOIN subjects sub ON m.subject_id = sub.subject_id
JOIN exams e ON m.exam_id = e.exam_id
ORDER BY s.roll_number, sub.subject_code, e.exam_id;

-- --------------------------------------------------------------------
-- QUERY 2.2: Departmental Curriculum & Credit Allocation
-- Purpose: Query course offerings mapped to departments and department heads.
-- Relational Path: subjects (sub) JOIN departments (d) ON sub.dept_id = d.dept_id
-- --------------------------------------------------------------------
SELECT 
    d.dept_name,
    d.hod_name,
    sub.subject_code,
    sub.subject_name,
    sub.credits,
    sub.semester
FROM subjects sub
JOIN departments d ON sub.dept_id = d.dept_id
ORDER BY d.dept_name, sub.semester, sub.subject_code;

-- --------------------------------------------------------------------
-- QUERY 2.3: Early Warning Alert: At-Risk & Failing Students
-- Purpose: Isolate students who scored below 50% in any examination,
--          enabling academic advisors to schedule remedial mentoring.
-- Filter: m.marks_obtained < 50.0
-- --------------------------------------------------------------------
SELECT 
    s.roll_number,
    s.first_name || ' ' || s.last_name AS student_name,
    s.email,
    d.dept_code,
    sub.subject_name,
    e.exam_name,
    m.marks_obtained
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN departments d ON s.dept_id = d.dept_id
JOIN subjects sub ON m.subject_id = sub.subject_id
JOIN exams e ON m.exam_id = e.exam_id
WHERE m.marks_obtained < 50.0
ORDER BY m.marks_obtained ASC;
