# Student Performance SQL Tracker 📊🎓

> **A comprehensive SQL analytics system designed to track student exam performance, identify top academic achievers, analyze department metrics, and uncover subject-level difficulty trends.**

[![SQL Engine](https://img.shields.io/badge/SQL-SQLite%203-blue?logo=sqlite)](https://sqlite.org/)
[![Python CLI](https://img.shields.io/badge/Python-3.10%2B-brightgreen?logo=python)](https://python.org/)
[![Tests](https://img.shields.io/badge/Tests-PyTest%20Passing-success?logo=pytest)](https://pytest.org/)

---

## 📌 Project Overview

Academic institutions generate large volumes of student assessment data. Without structured relational modeling and analytics, discovering at-risk students, subject-wise bottlenecks, and merit rank holders requires laborious manual calculation.

The **Student Performance SQL Tracker** solves this by implementing a normalized relational database schema alongside a rich suite of SQL queries that execute:
- **Filtered Extractions:** Querying specific grades, student transcripts, and pass/fail thresholds.
- **Relational Joins:** Navigating 5-table relationships between students, departments, subjects, exams, and marks.
- **Statistical Aggregations:** Computing weighted GPA, department averages, and filtering challenging subjects using `GROUP BY` and `HAVING`.
- **Analytical Window Functions:** Calculating percentile ranks and subject toppers using `DENSE_RANK() OVER (PARTITION BY ...)`.
- **Subject Trends:** Measuring failure rates, difficulty indexes, and midterm-to-final improvement deltas.

---

## 🗄️ Relational Database Schema (ER Design)

```mermaid
erDiagram
    DEPARTMENTS ||--o{ STUDENTS : "enrolls"
    DEPARTMENTS ||--o{ SUBJECTS : "offers"
    STUDENTS ||--o{ MARKS : "achieves"
    SUBJECTS ||--o{ MARKS : "evaluated_in"
    EXAMS ||--o{ MARKS : "conducts"

    DEPARTMENTS {
        int dept_id PK
        string dept_code UK
        string dept_name
        string hod_name
    }

    STUDENTS {
        int student_id PK
        string roll_number UK
        string first_name
        string last_name
        string email UK
        string gender
        int dept_id FK
        int batch_year
    }

    SUBJECTS {
        int subject_id PK
        string subject_code UK
        string subject_name
        int dept_id FK
        int credits
        int semester
    }

    EXAMS {
        int exam_id PK
        string exam_name
        string exam_type
        string academic_year
        int semester
    }

    MARKS {
        int mark_id PK
        int student_id FK
        int subject_id FK
        int exam_id FK
        real marks_obtained
        real max_marks
        date exam_date
    }
```

---

## 💡 SQL Concepts Covered & Query Catalog

| SQL Concept | Query File | Description |
|---|---|---|
| **SELECT, WHERE, CASE WHEN** | [`sql/queries/01_basic_queries.sql`](sql/queries/01_basic_queries.sql) | Filters honors students ($\ge 85$), maps numeric marks to letter grades (`A+`, `A`, `B`, `C`, `F`). |
| **Multi-Table JOINs** | [`sql/queries/02_joins.sql`](sql/queries/02_joins.sql) | 5-table `INNER JOIN` constructing complete student transcripts and identifying at-risk failing students. |
| **GROUP BY & HAVING** | [`sql/queries/03_aggregations.sql`](sql/queries/03_aggregations.sql) | Cumulative student GPA, department-level comparisons, and filtering difficult courses with average score $< 75$. |
| **Window Functions (`DENSE_RANK`)** | [`sql/queries/04_top_performers.sql`](sql/queries/04_top_performers.sql) | Top 10 institutional rank holders and subject toppers partitioned by exam type. |
| **Trends & Pass Rates** | [`sql/queries/05_subject_trends.sql`](sql/queries/05_subject_trends.sql) | Calculates pass percentages, failure counts, and midterm-to-final improvement deltas. |

---

## 🚀 Quickstart Guide

### 1. Clone & Install Dependencies
```bash
git clone https://github.com/deepak007679/student-performance-sql-tracker.git
cd student-performance-sql-tracker

pip install -r requirements.txt
```

### 2. Initialize and Seed the Database
```bash
python -m app.tracker --init
```
*Creates `data/students_performance.db` with all tables, constraints, foreign keys, and seeds 12 students across 3 departments with 56 exam records.*

### 3. Run Analytics Reports via CLI
```bash
# 1. View Top 10 Performers
python -m app.tracker --report top-performers

# 2. View Subject-wise Performance & Pass Rates
python -m app.tracker --report subject-trends

# 3. View Subject Toppers (Rank #1 in each subject)
python -m app.tracker --report subject-toppers

# 4. View Department-level Academic Comparison
python -m app.tracker --report department-summary

# 5. Generate Individual Student Academic Transcript
python -m app.tracker --transcript 25ETCS002
```

### 4. Run Automated Pytest Suite
```bash
pytest -v
```

---

## 📊 Sample CLI Output Preview

### Top 10 Overall Performers
```text
+--------+---------------+-----------------+-------------+------------------+---------------+
|   RANK | ROLL NUMBER   | STUDENT NAME    | DEPT CODE   |   GPA PERCENTAGE |   TOTAL SCORE |
+========+===============+=================+=============+==================+===============+
|      1 | 25ETCS002     | Priya Patel     | CSE         |            97.25 |        583.5  |
|      2 | 25ETAI001     | Kavya Reddy     | AIML        |            95.08 |        570.5  |
|      3 | 25ETEC001     | Meera Kapoor    | ECE         |            94.75 |        379    |
|      4 | 25ETCS001     | Aarav Sharma    | CSE         |            92.5  |        555    |
|      5 | 25ETAI003     | Sneha Deshmukh  | AIML        |            90.08 |        540.5  |
+--------+---------------+-----------------+-------------+------------------+---------------+
```

### Subject Trends & Pass Rates
```text
+----------------+---------------------------------+----------------------+----------+----------+------------+------------+------------+------------+
| SUBJECT CODE   | SUBJECT NAME                    |   STUDENTS EVALUATED |   PASSED |   FAILED |   PASS PCT |   AVG MARK |   MIN MARK |   MAX MARK |
+================+=================================+======================+==========+==========+============+============+============+============+
| EC302          | Digital Signal Processing       |                    8 |        6 |        2 |       75   |      68.56 |         39 |         95 |
| CS301          | Database Management Systems     |                   16 |       14 |        2 |       87.5 |      78.66 |         38 |         99 |
| CS303          | Operating Systems               |                    8 |        8 |        0 |      100   |      77.62 |         48 |         98 |
| CS302          | Data Structures & Algorithms    |                    8 |        8 |        0 |      100   |      81.62 |         55 |       97.5 |
+----------------+---------------------------------+----------------------+----------+----------+------------+------------+------------+------------+
```

---

## 👨‍💻 Author
* **Deepak R**  
* **GitHub Profile:** [@deepak007679](https://github.com/deepak007679)
