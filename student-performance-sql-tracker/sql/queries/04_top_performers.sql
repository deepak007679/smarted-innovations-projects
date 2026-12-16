-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/queries/04_top_performers.sql
-- CONCEPTS: Common Table Expressions (WITH / CTE), Window Functions (DENSE_RANK)
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 4.1: Overall Institutional Top 10 Performers (CTE + Window Function)
-- Purpose: Compute the university-wide merit list ordered by GPA.
-- Architecture:
--   1. CTE 'StudentTotals' calculates each student's average and total marks.
--   2. DENSE_RANK() OVER (ORDER BY gpa_percentage DESC) assigns consecutive
--      rankings without rank skipping in the case of score ties.
--   3. LIMIT 10 restricts output to the top tier achievers.
-- --------------------------------------------------------------------
WITH StudentTotals AS (
    SELECT 
        s.student_id,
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
    DENSE_RANK() OVER (ORDER BY gpa_percentage DESC) AS institutional_rank,
    roll_number,
    student_name,
    dept_code,
    gpa_percentage,
    total_score
FROM StudentTotals
LIMIT 10;

-- --------------------------------------------------------------------
-- QUERY 4.2: Subject Toppers (PARTITION BY Window Function)
-- Purpose: Identify the #1 scoring student in every subject and exam term.
-- Architecture:
--   - PARTITION BY sub.subject_id, m.exam_id: Segregates calculation groups
--     per subject and per exam term independently.
--   - ORDER BY m.marks_obtained DESC: Sorts highest scores to rank #1.
--   - WHERE rank_in_subject = 1 filters exclusively for subject toppers.
-- --------------------------------------------------------------------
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
