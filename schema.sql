-- ----------------------------------------------------------------------------
-- Schema for Elite School Student Records Management System
-- ----------------------------------------------------------------------------

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS elite_school;
USE elite_school;

-- ----------------------------------------------------------------------------
-- 2. USERACCOUNT: holds login credentials and role-based access
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS UserAccount (
  user_id        INT AUTO_INCREMENT PRIMARY KEY,
  username       VARCHAR(50)  NOT NULL UNIQUE,
  password_hash  VARCHAR(255) NOT NULL,
  role           ENUM('admin','teacher','guardian','student') NOT NULL,
  created_at     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 3. STUDENT: personal profile linked to a UserAccount
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Student (
  student_id      INT AUTO_INCREMENT PRIMARY KEY,
  user_id         INT          NOT NULL,
  first_name      VARCHAR(50)  NOT NULL,
  last_name       VARCHAR(50)  NOT NULL,
  date_of_birth   DATE         NOT NULL,
  gender          ENUM('M','F')NOT NULL,
  email           VARCHAR(100) NOT NULL UNIQUE,
  phone           VARCHAR(20),
  admission_date  DATE         NOT NULL,
  graduation_date DATE,
  FOREIGN KEY (user_id) REFERENCES UserAccount(user_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 4. TEACHER: profile for teacher users
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Teacher (
  teacher_id     INT AUTO_INCREMENT PRIMARY KEY,
  user_id        INT          NOT NULL,
  department     VARCHAR(100),
  hire_date      DATE,
  FOREIGN KEY (user_id) REFERENCES UserAccount(user_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 5. GUARDIAN: profile for guardian users
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Guardian (
  guardian_id   INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT          NOT NULL,
  relationship  VARCHAR(50),      -- e.g. 'mother', 'father'
  phone         VARCHAR(20),
  FOREIGN KEY (user_id) REFERENCES UserAccount(user_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 6. STUDENTGUARDIAN: junction table for M–N between Student and Guardian
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS StudentGuardian (
  student_id   INT NOT NULL,
  guardian_id  INT NOT NULL,
  PRIMARY KEY (student_id, guardian_id),
  FOREIGN KEY (student_id)  REFERENCES Student(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  FOREIGN KEY (guardian_id) REFERENCES Guardian(guardian_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 7. CLASS: each class/program is taught by one teacher
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Class (
  class_id      INT AUTO_INCREMENT PRIMARY KEY,
  teacher_id    INT          NOT NULL,
  name          VARCHAR(100) NOT NULL,
  description   TEXT,
  level         VARCHAR(20)  NOT NULL,    -- e.g. 'Grade 1', 'Form 2'
  academic_year VARCHAR(9)   NOT NULL,    -- format '2024/2025'
  FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 8. ENROLLMENT: junction between Student and Class
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Enrollment (
  enrollment_id   INT AUTO_INCREMENT PRIMARY KEY,
  student_id      INT          NOT NULL,
  class_id        INT          NOT NULL,
  enrollment_date DATE         NOT NULL,
  status          ENUM('active','completed','dropped') 
                  NOT NULL DEFAULT 'active',
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  FOREIGN KEY (class_id)   REFERENCES Class(class_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 9. GRADE: records term scores per enrollment
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Grade (
  grade_id       INT AUTO_INCREMENT PRIMARY KEY,
  enrollment_id  INT          NOT NULL,
  subject        VARCHAR(50)  NOT NULL,
  term           VARCHAR(20)  NOT NULL,    -- e.g. 'Term 1', 'Mid Year'
  score          DECIMAL(5,2) NOT NULL 
                  CHECK (score BETWEEN 0 AND 100),
  FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 10. ATTENDANCE: daily status per enrollment
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Attendance (
  attendance_id  INT AUTO_INCREMENT PRIMARY KEY,
  enrollment_id  INT          NOT NULL,
  date           DATE         NOT NULL,
  status         ENUM('present','absent','late') NOT NULL,
  FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 11. TRANSCRIPT: metadata for generated PDF transcripts
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Transcript (
  transcript_id  INT AUTO_INCREMENT PRIMARY KEY,
  student_id     INT          NOT NULL,
  academic_year  VARCHAR(9)   NOT NULL,
  generated_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  file_path      VARCHAR(255) NOT NULL,
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- End of schema
