-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/queries/01_basic_queries.sql
-- CONCEPTS: SELECT, WHERE filtering, String Concatenation, ORDER BY, CASE WHEN
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 1.1: Department Student Roster
-- Purpose: Extract all registered students in Computer Science (dept_id = 1).
-- Features:
--   - Uses string concatenation (||) to merge first and last names.
--   - Filters rows using the WHERE clause.
--   - Sorts records alphanumerically by roll_number using ORDER BY.
-- --------------------------------------------------------------------
SELECT 
    roll_number,
    first_name || ' ' || last_name AS full_name,
    email,
    gender,
    batch_year
FROM students
WHERE dept_id = 1
ORDER BY roll_number ASC;

-- --------------------------------------------------------------------
-- QUERY 1.2: High-Performance Distinction Filtering
-- Purpose: Retrieve all marks scoring 85% or higher.
-- Features:
--   - Calculates dynamic percentage: (marks_obtained / max_marks) * 100.
--   - Applies ROUND(..., 2) to format numerical output.
--   - Filters scores with comparison operator (marks_obtained >= 85.0).
--   - Sorts in descending order to surface the highest scores first.
-- --------------------------------------------------------------------
SELECT 
    student_id,
    subject_id,
    marks_obtained,
    max_marks,
    ROUND((marks_obtained / max_marks) * 100, 2) AS percentage
FROM marks
WHERE marks_obtained >= 85.0
ORDER BY marks_obtained DESC;

-- --------------------------------------------------------------------
-- QUERY 1.3: Dynamic Letter Grading & Pass/Fail Status via CASE WHEN
-- Purpose: Classify raw numeric scores into institutional letter grades.
-- Features:
--   - Employs conditional CASE WHEN logic:
--       * >= 90: 'A+ (Outstanding)'
--       * >= 80: 'A (Excellent)'
--       * >= 70: 'B (Good)'
--       * >= 50: 'C (Pass)'
--       * < 50:  'F (Fail)'
--   - Assigns a binary PASS/FAIL status based on the 50% passing threshold.
-- --------------------------------------------------------------------
SELECT 
    mark_id,
    student_id,
    subject_id,
    marks_obtained,
    CASE 
        WHEN marks_obtained >= 90 THEN 'A+ (Outstanding)'
        WHEN marks_obtained >= 80 THEN 'A (Excellent)'
        WHEN marks_obtained >= 70 THEN 'B (Good)'
        WHEN marks_obtained >= 50 THEN 'C (Pass)'
        ELSE 'F (Fail)'
    END AS letter_grade,
    CASE 
        WHEN marks_obtained >= 50 THEN 'PASS'
        ELSE 'FAIL'
    END AS status
FROM marks
ORDER BY marks_obtained DESC;
