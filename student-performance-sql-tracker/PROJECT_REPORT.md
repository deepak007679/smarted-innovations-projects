# Comprehensive Project Report: Student Performance SQL Tracker

**Project Title:** Student Performance SQL Tracker  
**Author:** Deepak R  
**Institution:** Ramaiah University of Applied Sciences (RUAS), Bengaluru  
**Department:** Department of Computer Science & Engineering  
**Public GitHub Repository:** [https://github.com/deepak007679/student-performance-sql-tracker](https://github.com/deepak007679/student-performance-sql-tracker)  
**Submission Date:** September 14, 2026  

---

## 1. Introduction
Academic institutions generate extensive volumes of student evaluation data every semester. Without robust database architecture and analytical querying, raw scores remain trapped in disparate spreadsheets. The **Student Performance SQL Tracker** provides a centralized, normalized relational database system paired with an analytical query suite. It empowers academic coordinators, heads of departments, and instructors to track marks, recognize high achievers, identify at-risk students, and analyze course pass/fail distributions.

---

## 2. Project Objective
The primary goals of this project are:
1. **Normalized Relational Modeling:** Design a 3NF relational schema linking students, academic departments, courses/subjects, exam terms, and marks.
2. **Advanced SQL Query Engineering:** Implement fundamental and advanced SQL capabilities:
   - Conditional evaluation with `CASE WHEN`.
   - Multi-table relational queries via 5-table `INNER JOIN` operations.
   - Statistical summaries using `GROUP BY` and `HAVING`.
   - Merit ranking and topper discovery using window functions (`DENSE_RANK() OVER (PARTITION BY ...)`).
3. **Actionable Academic Insights:** Detect subject difficulty indexes, identify courses with low pass percentages, and measure midterm-to-final improvement deltas.
4. **Developer-Friendly CLI & Verification:** Provide an interactive Python CLI tool and a deterministic automated test suite (`pytest`) ensuring 100% query reliability.

---

## 3. Methodology & Technology Stack
- **Database Engine:** SQLite 3 (zero-configuration, ACID-compliant relational engine).
- **Core Query Language:** SQL (ANSI SQL compliant DDL and DML).
- **Programming Language:** Python 3.14.
- **Reporting & Formatting:** `tabulate` (CLI ASCII grid tables), `ReportLab` (PDF generation).
- **Testing Framework:** `pytest` for automated test execution.
- **Version Control:** Git & GitHub (`deepak007679/student-performance-sql-tracker`).

---

## 4. Database Schema Design

The relational database consists of 5 normalized entities:
1. `departments` (`dept_id`, `dept_code`, `dept_name`, `hod_name`)
2. `students` (`student_id`, `roll_number`, `first_name`, `last_name`, `email`, `gender`, `dept_id`, `batch_year`)
3. `subjects` (`subject_id`, `subject_code`, `subject_name`, `dept_id`, `credits`, `semester`)
4. `exams` (`exam_id`, `exam_name`, `exam_type`, `academic_year`, `semester`)
5. `marks` (`mark_id`, `student_id`, `subject_id`, `exam_id`, `marks_obtained`, `max_marks`, `exam_date`)

---

## 5. SQL Implementation Details

### Query Suite Organization
- **`sql/01_schema.sql`**: Complete DDL creating tables, primary keys, foreign keys with `ON DELETE CASCADE`, check constraints, and performance indexes.
- **`sql/02_seed_data.sql`**: Populates realistic student cohort (12 students, 3 departments, 7 subjects, 64 exam evaluations across Midterm and Final terms).
- **`sql/queries/01_basic_queries.sql`**: Selective filtering, ordering, and letter grade conversion using `CASE WHEN` (`A+`, `A`, `B`, `C`, `F`).
- **`sql/queries/02_joins.sql`**: 5-table relational joins producing unified gradebooks and flagging failing records.
- **`sql/queries/03_aggregations.sql`**: Weighted GPAs, department-level comparisons, and `HAVING` filters identifying tough subjects.
- **`sql/queries/04_top_performers.sql`**: Institutional merit rankings and subject toppers via `DENSE_RANK()`.
- **`sql/queries/05_subject_trends.sql`**: Subject pass rates, difficulty index, and exam progression metrics.

---

## 6. Results and Key Findings

### 6.1 Institutional Top Performers
| Rank | Roll Number | Student Name | Department | GPA % | Total Score |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | 25ETCS002 | Priya Patel | CSE | 97.25% | 583.5 / 600 |
| 2 | 25ETAI001 | Kavya Reddy | AIML | 95.08% | 570.5 / 600 |
| 3 | 25ETEC001 | Meera Kapoor | ECE | 94.75% | 379.0 / 400 |
| 4 | 25ETCS001 | Aarav Sharma | CSE | 92.42% | 554.5 / 600 |
| 5 | 25ETAI003 | Sneha Deshmukh | AIML | 90.08% | 540.5 / 600 |

### 6.2 Subject-Wise Difficulty & Pass Rate Trends
- **Most Challenging Course:** *Digital Signal Processing (EC302)* recorded a **75.0% pass rate** and the lowest mean score (69.81).
- **Highest Performing Course:** *Machine Learning Foundations (AI301)* and *Probability & Statistics for AI (AI302)* achieved **100% pass rates** with mean scores exceeding 77.8.
- **Improvement Delta:** Students showed a positive progression from Midterm to Final exams across all departments, with an average score increase of **+4.8 points** in the Final exams.

### 6.3 Automated Test Verification
- All 4 automated test suites passed deterministically in **0.33 seconds** via `pytest -v tests/test_tracker.py`.

---

## 7. Conclusion
The **Student Performance SQL Tracker** successfully fulfills all academic objectives. It demonstrates practical mastery of SQL schema design, relational algebra, multi-table navigation, group aggregations, and advanced window functions. The project provides an end-to-end operational tool with CLI execution, comprehensive test coverage, and clear documentation.

---

## 8. Artifacts and File Manifest
- `Student_Performance_SQL_Tracker_Project_Report.pdf` (Official comprehensive PDF report)
- `sql/01_schema.sql` (Database schema DDL)
- `sql/02_seed_data.sql` (Benchmark dataset)
- `sql/queries/*.sql` (5 modular SQL analytical query files)
- `app/database.py` (SQLite connection & query execution engine)
- `app/tracker.py` (Interactive Python CLI & reporting tool)
- `tests/test_tracker.py` (Automated pytest suite)
- `README.md` (Project overview & usage instructions)
- `requirements.txt` (Project dependencies)
