-- ====================================================================
-- Realistic Seed Dataset for Student Performance Tracker
-- Covers multiple engineering disciplines, terms, and score spectra
-- ====================================================================

-- 1. Departments
INSERT INTO departments (dept_id, dept_code, dept_name, hod_name) VALUES
(1, 'CSE', 'Computer Science and Engineering', 'Dr. Aris Thorne'),
(2, 'AIML', 'Artificial Intelligence and Machine Learning', 'Dr. Elena Vance'),
(3, 'ECE', 'Electronics and Communication Engineering', 'Dr. Marcus Brody');

-- 2. Students
INSERT INTO students (student_id, roll_number, first_name, last_name, email, gender, dept_id, batch_year) VALUES
(1, '25ETCS001', 'Aarav', 'Sharma', 'aarav.sharma@campus.edu', 'Male', 1, 2026),
(2, '25ETCS002', 'Priya', 'Patel', 'priya.patel@campus.edu', 'Female', 1, 2026),
(3, '25ETCS003', 'Rohan', 'Verma', 'rohan.verma@campus.edu', 'Male', 1, 2026),
(4, '25ETCS004', 'Ananya', 'Iyer', 'ananya.iyer@campus.edu', 'Female', 1, 2026),
(5, '25ETAI001', 'Kavya', 'Reddy', 'kavya.reddy@campus.edu', 'Female', 2, 2026),
(6, '25ETAI002', 'Aditya', 'Nair', 'aditya.nair@campus.edu', 'Male', 2, 2026),
(7, '25ETAI003', 'Sneha', 'Deshmukh', 'sneha.deshmukh@campus.edu', 'Female', 2, 2026),
(8, '25ETAI004', 'Vikram', 'Rao', 'vikram.rao@campus.edu', 'Male', 2, 2026),
(9, '25ETEC001', 'Meera', 'Kapoor', 'meera.kapoor@campus.edu', 'Female', 3, 2026),
(10, '25ETEC002', 'Karan', 'Mehta', 'karan.mehta@campus.edu', 'Male', 3, 2026),
(11, '25ETEC003', 'Tanvi', 'Joshi', 'tanvi.joshi@campus.edu', 'Female', 3, 2026),
(12, '25ETEC004', 'Siddharth', 'Chopra', 'siddharth.chopra@campus.edu', 'Male', 3, 2026);

-- 3. Subjects
INSERT INTO subjects (subject_id, subject_code, subject_name, dept_id, credits, semester) VALUES
(1, 'CS301', 'Database Management Systems', 1, 4, 3),
(2, 'CS302', 'Data Structures & Algorithms', 1, 4, 3),
(3, 'CS303', 'Operating Systems', 1, 3, 3),
(4, 'AI301', 'Machine Learning Foundations', 2, 4, 3),
(5, 'AI302', 'Probability & Statistics for AI', 2, 4, 3),
(6, 'EC301', 'Signals and Systems', 3, 4, 3),
(7, 'EC302', 'Digital Signal Processing', 3, 4, 3);

-- 4. Exams
INSERT INTO exams (exam_id, exam_name, exam_type, academic_year, semester) VALUES
(1, 'Midterm Examination Fall 2026', 'Midterm', '2026-2027', 3),
(2, 'End-Semester Final Fall 2026', 'Final', '2026-2027', 3);

-- 5. Marks Data
-- Midterm Exam (exam_id = 1)
-- CSE Students
INSERT INTO marks (student_id, subject_id, exam_id, marks_obtained, max_marks, exam_date) VALUES
(1, 1, 1, 94.0, 100, '2026-10-10'),
(1, 2, 1, 88.5, 100, '2026-10-12'),
(1, 3, 1, 91.0, 100, '2026-10-14'),

(2, 1, 1, 98.0, 100, '2026-10-10'),
(2, 2, 1, 96.0, 100, '2026-10-12'),
(2, 3, 1, 95.0, 100, '2026-10-14'),

(3, 1, 1, 62.0, 100, '2026-10-10'),
(3, 2, 1, 55.0, 100, '2026-10-12'),
(3, 3, 1, 48.0, 100, '2026-10-14'),

(4, 1, 1, 82.0, 100, '2026-10-10'),
(4, 2, 1, 79.0, 100, '2026-10-12'),
(4, 3, 1, 84.0, 100, '2026-10-14');

-- AIML Students
INSERT INTO marks (student_id, subject_id, exam_id, marks_obtained, max_marks, exam_date) VALUES
(5, 4, 1, 97.0, 100, '2026-10-11'),
(5, 5, 1, 93.5, 100, '2026-10-13'),
(5, 1, 1, 92.0, 100, '2026-10-10'),

(6, 4, 1, 74.0, 100, '2026-10-11'),
(6, 5, 1, 68.0, 100, '2026-10-13'),
(6, 1, 1, 71.0, 100, '2026-10-10'),

(7, 4, 1, 89.0, 100, '2026-10-11'),
(7, 5, 1, 91.0, 100, '2026-10-13'),
(7, 1, 1, 86.5, 100, '2026-10-10'),

(8, 4, 1, 58.0, 100, '2026-10-11'),
(8, 5, 1, 52.0, 100, '2026-10-13'),
(8, 1, 1, 38.0, 100, '2026-10-10'); -- Fail in DBMS

-- ECE Students
INSERT INTO marks (student_id, subject_id, exam_id, marks_obtained, max_marks, exam_date) VALUES
(9, 6, 1, 95.0, 100, '2026-10-15'),
(9, 7, 1, 92.0, 100, '2026-10-17'),

(10, 6, 1, 81.0, 100, '2026-10-15'),
(10, 7, 1, 76.5, 100, '2026-10-17'),

(11, 6, 1, 70.0, 100, '2026-10-15'),
(11, 7, 1, 65.0, 100, '2026-10-17'),

(12, 6, 1, 45.0, 100, '2026-10-15'),
(12, 7, 1, 39.0, 100, '2026-10-17'); -- Fail in DSP

-- Final Exam (exam_id = 2)
INSERT INTO marks (student_id, subject_id, exam_id, marks_obtained, max_marks, exam_date) VALUES
(1, 1, 2, 96.0, 100, '2026-12-15'),
(1, 2, 2, 91.0, 100, '2026-12-17'),
(1, 3, 2, 94.0, 100, '2026-12-19'),

(2, 1, 2, 99.0, 100, '2026-12-15'),
(2, 2, 2, 97.5, 100, '2026-12-17'),
(2, 3, 2, 98.0, 100, '2026-12-19'),

(3, 1, 2, 68.0, 100, '2026-12-15'),
(3, 2, 2, 60.0, 100, '2026-12-17'),
(3, 3, 2, 54.0, 100, '2026-12-19'),

(4, 1, 2, 86.0, 100, '2026-12-15'),
(4, 2, 2, 83.0, 100, '2026-12-17'),
(4, 3, 2, 87.0, 100, '2026-12-19'),

(5, 4, 2, 99.0, 100, '2026-12-16'),
(5, 5, 2, 95.0, 100, '2026-12-18'),
(5, 1, 2, 94.0, 100, '2026-12-15'),

(6, 4, 2, 79.0, 100, '2026-12-16'),
(6, 5, 2, 72.0, 100, '2026-12-18'),
(6, 1, 2, 75.0, 100, '2026-12-15'),

(7, 4, 2, 92.0, 100, '2026-12-16'),
(7, 5, 2, 93.0, 100, '2026-12-18'),
(7, 1, 2, 89.0, 100, '2026-12-15'),

(8, 4, 2, 63.0, 100, '2026-12-16'),
(8, 5, 2, 58.0, 100, '2026-12-18'),
(8, 1, 2, 44.0, 100, '2026-12-15'),

(9, 6, 2, 97.0, 100, '2026-12-20'),
(9, 7, 2, 95.0, 100, '2026-12-22'),

(10, 6, 2, 85.0, 100, '2026-12-20'),
(10, 7, 2, 80.0, 100, '2026-12-22'),

(11, 6, 2, 74.0, 100, '2026-12-20'),
(11, 7, 2, 69.0, 100, '2026-12-22'),

(12, 6, 2, 49.0, 100, '2026-12-20'),
(12, 7, 2, 42.0, 100, '2026-12-22');
