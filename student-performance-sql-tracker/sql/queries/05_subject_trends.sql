-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/queries/05_subject_trends.sql
-- CONCEPTS: Conditional Aggregation (SUM + CASE WHEN), Pass Percentages, Term Trends
-- ====================================================================

-- --------------------------------------------------------------------
-- QUERY 5.1: Subject Difficulty Index & Pass Rate Analysis
-- Purpose: Measure course pass rates, fail counts, and statistical spreads.
-- Techniques:
--   - SUM(CASE WHEN m.marks_obtained >= 50.0 THEN 1 ELSE 0 END):
--     Counts number of passing grades without separate subqueries.
--   - Pass Percentage formula: (passed_count * 100.0) / total_evaluated.
-- --------------------------------------------------------------------
SELECT 
    sub.subject_code,
    sub.subject_name,
    COUNT(m.mark_id) AS total_students_appeared,
    SUM(CASE WHEN m.marks_obtained >= 50.0 THEN 1 ELSE 0 END) AS passed_count,
    SUM(CASE WHEN m.marks_obtained < 50.0 THEN 1 ELSE 0 END) AS failed_count,
    ROUND((SUM(CASE WHEN m.marks_obtained >= 50.0 THEN 1 ELSE 0 END) * 100.0) / COUNT(m.mark_id), 1) AS pass_percentage,
    ROUND(AVG(m.marks_obtained), 2) AS mean_score,
    ROUND(MIN(m.marks_obtained), 2) AS lowest_score,
    ROUND(MAX(m.marks_obtained), 2) AS highest_score
FROM subjects sub
JOIN marks m ON sub.subject_id = m.subject_id
GROUP BY sub.subject_id, sub.subject_code, sub.subject_name
ORDER BY pass_percentage ASC, mean_score ASC;

-- --------------------------------------------------------------------
-- QUERY 5.2: Academic Progression: Midterm vs Final Exam Deltas
-- Purpose: Track student cohort performance evolution between terms.
-- Techniques:
--   - Uses conditional AVG(CASE WHEN e.exam_type = 'Midterm' THEN ...)
--     to compute midterm and final averages in side-by-side columns.
--   - Computes improvement_delta = final_avg - midterm_avg.
-- --------------------------------------------------------------------
SELECT 
    sub.subject_code,
    sub.subject_name,
    ROUND(AVG(CASE WHEN e.exam_type = 'Midterm' THEN m.marks_obtained END), 2) AS midterm_avg,
    ROUND(AVG(CASE WHEN e.exam_type = 'Final' THEN m.marks_obtained END), 2) AS final_avg,
    ROUND(
        AVG(CASE WHEN e.exam_type = 'Final' THEN m.marks_obtained END) - 
        AVG(CASE WHEN e.exam_type = 'Midterm' THEN m.marks_obtained END), 
        2
    ) AS improvement_delta
FROM subjects sub
JOIN marks m ON sub.subject_id = m.subject_id
JOIN exams e ON m.exam_id = e.exam_id
GROUP BY sub.subject_id, sub.subject_code, sub.subject_name
ORDER BY improvement_delta DESC;
