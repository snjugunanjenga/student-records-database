USE elite_school;

-- ----------------------------------------------------------------------------
-- 1. USERACCOUNT: insert one admin, two teachers, two guardians, two students
-- ----------------------------------------------------------------------------
INSERT INTO UserAccount (user_id, username, password_hash, role) VALUES
  (1, 'admin1',        'hashedpwd_admin1',  'admin'),
  (2, 'teacher_jane',  'hashedpwd_jane',    'teacher'),
  (3, 'teacher_john',  'hashedpwd_john',    'teacher'),
  (4, 'guardian_mary', 'hashedpwd_mary',    'guardian'),
  (5, 'guardian_mark', 'hashedpwd_mark',    'guardian'),
  (6, 'student_anna',  'hashedpwd_anna',    'student'),
  (7, 'student_bob',   'hashedpwd_bob',     'student');

-- ----------------------------------------------------------------------------
-- 2. STUDENT: two sample students
-- ----------------------------------------------------------------------------
INSERT INTO Student (student_id, user_id, first_name, last_name, date_of_birth, gender, email, phone, admission_date)
VALUES
  (1, 6, 'Anna', 'Smith', '2008-04-15', 'F', 'anna.smith@example.com', '0712000001', '2024-09-01'),
  (2, 7, 'Bob',  'Johnson','2007-11-22', 'M', 'bob.johnson@example.com', '0712000002', '2024-09-01');

-- ----------------------------------------------------------------------------
-- 3. TEACHER: two sample teachers
-- ----------------------------------------------------------------------------
INSERT INTO Teacher (teacher_id, user_id, department, hire_date)
VALUES
  (1, 2, 'Mathematics', '2020-01-10'),
  (2, 3, 'Science',     '2019-08-05');

-- ----------------------------------------------------------------------------
-- 4. GUARDIAN: two sample guardians
-- ----------------------------------------------------------------------------
INSERT INTO Guardian (guardian_id, user_id, relationship, phone)
VALUES
  (1, 4, 'mother', '0712000101'),
  (2, 5, 'father', '0712000102');

-- ----------------------------------------------------------------------------
-- 5. STUDENTGUARDIAN: link each student to one guardian
-- ----------------------------------------------------------------------------
INSERT INTO StudentGuardian (student_id, guardian_id)
VALUES
  (1, 1),  -- Anna’s mother
  (2, 2);  -- Bob’s father

-- ----------------------------------------------------------------------------
-- 6. CLASS: two classes for Grade 10
-- ----------------------------------------------------------------------------
INSERT INTO Class (class_id, teacher_id, name, description, level, academic_year)
VALUES
  (1, 1, 'Grade 10 Mathematics', 'Math for Grade 10', 'Grade 10', '2024/2025'),
  (2, 2, 'Grade 10 Science',     'Science for Grade 10', 'Grade 10', '2024/2025');

-- ----------------------------------------------------------------------------
-- 7. ENROLLMENT: assign students to classes
-- ----------------------------------------------------------------------------
INSERT INTO Enrollment (enrollment_id, student_id, class_id, enrollment_date, status)
VALUES
  (1, 1, 1, '2024-09-01', 'active'),  -- Anna in Math
  (2, 1, 2, '2024-09-01', 'active'),  -- Anna in Science
  (3, 2, 1, '2024-09-01', 'active');  -- Bob in Math

-- ----------------------------------------------------------------------------
-- 8. GRADE: sample term scores
-- ----------------------------------------------------------------------------
INSERT INTO Grade (grade_id, enrollment_id, subject, term, score)
VALUES
  (1, 1, 'Mathematics', 'Term 1', 88.50),
  (2, 1, 'Mathematics', 'Term 2', 91.00),
  (3, 2, 'Science',     'Term 1', 85.00),
  (4, 3, 'Mathematics', 'Term 1', 76.25);

-- ----------------------------------------------------------------------------
-- 9. ATTENDANCE: a few daily records
-- ----------------------------------------------------------------------------
INSERT INTO Attendance (attendance_id, enrollment_id, date, status)
VALUES
  (1, 1, '2024-09-01', 'present'),
  (2, 1, '2024-09-02', 'late'),
  (3, 2, '2024-09-01', 'present'),
  (4, 3, '2024-09-01', 'absent');

-- ----------------------------------------------------------------------------
-- 10. TRANSCRIPT: generated PDF metadata for Anna
-- ----------------------------------------------------------------------------
INSERT INTO Transcript (transcript_id, student_id, academic_year, file_path)
VALUES
  (1, 1, '2024/2025', '/transcripts/anna_2024_2025.pdf');
