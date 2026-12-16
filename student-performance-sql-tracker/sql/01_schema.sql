-- ====================================================================
-- PROJECT: Student Performance SQL Tracker
-- FILE: sql/01_schema.sql
-- PURPOSE: Data Definition Language (DDL) defining the normalized 3NF schema.
-- ENTITIES: departments, students, subjects, exams, marks.
-- AUTHOR: Deepak R
-- ====================================================================

-- --------------------------------------------------------------------
-- Drop existing tables in reverse dependency order to prevent FK violations
-- --------------------------------------------------------------------
DROP TABLE IF EXISTS marks;
DROP TABLE IF EXISTS exams;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- --------------------------------------------------------------------
-- TABLE 1: departments
-- Stores academic departments (e.g., CSE, AIML, ECE) and their leadership.
-- Primary Key: dept_id (Integer surrogate key)
-- Constraints: Unique dept_code ensures no duplicate department identifiers.
-- --------------------------------------------------------------------
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY AUTOINCREMENT,   -- Unique auto-incrementing ID
    dept_code VARCHAR(10) UNIQUE NOT NULL,       -- Short identifier (e.g., 'CSE', 'AIML')
    dept_name VARCHAR(100) NOT NULL,             -- Full department title
    hod_name VARCHAR(100) NOT NULL               -- Head of Department for administrative queries
);

-- --------------------------------------------------------------------
-- TABLE 2: students
-- Captures individual student demographic and academic enrollment data.
-- Primary Key: student_id
-- Foreign Key: dept_id references departments(dept_id)
-- Constraints: roll_number and email must be unique across the institution.
-- --------------------------------------------------------------------
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT, -- Unique internal student ID
    roll_number VARCHAR(20) UNIQUE NOT NULL,      -- University registration number (e.g., '25ETCS001')
    first_name VARCHAR(50) NOT NULL,              -- Student first name
    last_name VARCHAR(50) NOT NULL,               -- Student family name
    email VARCHAR(100) UNIQUE NOT NULL,           -- Institutional email address
    gender VARCHAR(10) CHECK(gender IN ('Male', 'Female', 'Other')), -- Domain constraint for demographic analytics
    dept_id INTEGER NOT NULL,                     -- Foreign key linking student to enrolled department
    batch_year INTEGER NOT NULL,                  -- Graduation cohort year (e.g., 2026)
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE
);

-- --------------------------------------------------------------------
-- TABLE 3: subjects
-- Catalog of academic courses offered across semesters.
-- Primary Key: subject_id
-- Foreign Key: dept_id references departments(dept_id)
-- Constraints: credits must be positive; semester constrained between 1 and 8.
-- --------------------------------------------------------------------
CREATE TABLE subjects (
    subject_id INTEGER PRIMARY KEY AUTOINCREMENT, -- Unique internal subject ID
    subject_code VARCHAR(20) UNIQUE NOT NULL,     -- Course catalog code (e.g., 'CS301', 'AI301')
    subject_name VARCHAR(100) NOT NULL,           -- Descriptive course name
    dept_id INTEGER NOT NULL,                     -- Department managing and teaching this course
    credits INTEGER DEFAULT 4 CHECK(credits > 0), -- Credit weight used for weighted GPA calculations
    semester INTEGER CHECK(semester BETWEEN 1 AND 8), -- Academic semester in which course is offered
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE
);

-- --------------------------------------------------------------------
-- TABLE 4: exams
-- Represents formal assessment terms (e.g., Midterms, End-Semester Finals).
-- Primary Key: exam_id
-- Constraints: exam_type restricted to 'Midterm', 'Final', or 'Internal'.
-- --------------------------------------------------------------------
CREATE TABLE exams (
    exam_id INTEGER PRIMARY KEY AUTOINCREMENT,    -- Unique exam identifier
    exam_name VARCHAR(100) NOT NULL,              -- Descriptive name (e.g., 'Midterm Fall 2026')
    exam_type VARCHAR(20) CHECK(exam_type IN ('Midterm', 'Final', 'Internal')), -- Assessment classification
    academic_year VARCHAR(20) NOT NULL,           -- Academic cycle (e.g., '2026-2027')
    semester INTEGER NOT NULL                     -- Semester cycle being evaluated
);

-- --------------------------------------------------------------------
-- TABLE 5: marks
-- Central fact/transaction table recording marks obtained by students.
-- Foreign Keys: student_id, subject_id, exam_id
-- Constraints: Composite UNIQUE(student_id, subject_id, exam_id) ensures
--              a student cannot have duplicate marks for the same exam.
--              marks_obtained bounded between 0 and max_marks.
-- --------------------------------------------------------------------
CREATE TABLE marks (
    mark_id INTEGER PRIMARY KEY AUTOINCREMENT,    -- Unique score record ID
    student_id INTEGER NOT NULL,                  -- Reference to the student
    subject_id INTEGER NOT NULL,                  -- Reference to the evaluated course
    exam_id INTEGER NOT NULL,                     -- Reference to the exam term
    marks_obtained REAL NOT NULL CHECK(marks_obtained >= 0 AND marks_obtained <= 100), -- Raw score
    max_marks REAL DEFAULT 100 CHECK(max_marks > 0), -- Maximum scale (default 100)
    exam_date DATE NOT NULL,                      -- Date of evaluation
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE,
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id) ON DELETE CASCADE,
    UNIQUE(student_id, subject_id, exam_id)       -- Composite uniqueness rule
);

-- --------------------------------------------------------------------
-- INDEXING: Optimizing Join & Filtering Performance
-- B-Tree indexes significantly accelerate multi-table joins and range queries.
-- --------------------------------------------------------------------
CREATE INDEX idx_marks_student ON marks(student_id); -- Speeds up transcript retrieval by student
CREATE INDEX idx_marks_subject ON marks(subject_id); -- Accelerates subject-level aggregations
CREATE INDEX idx_marks_exam ON marks(exam_id);       -- Enhances exam-specific reporting
CREATE INDEX idx_students_dept ON students(dept_id); -- Optimizes departmental group filters
