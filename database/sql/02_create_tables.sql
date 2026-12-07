
CREATE TABLE users (
 user_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 first_name VARCHAR(80) NOT NULL, last_name VARCHAR(80) NOT NULL,
 email VARCHAR(255) NOT NULL UNIQUE, password_hash TEXT NOT NULL,
 role VARCHAR(20) NOT NULL CHECK(role IN ('student','lecturer','administrator')),
 is_active BOOLEAN NOT NULL DEFAULT TRUE, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
 department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 department_name VARCHAR(150) NOT NULL UNIQUE, department_code VARCHAR(20) NOT NULL UNIQUE,
 description TEXT, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE academic_terms (
 term_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 term_name VARCHAR(80) NOT NULL, academic_year VARCHAR(20) NOT NULL,
 start_date DATE NOT NULL, end_date DATE NOT NULL,
 status VARCHAR(20) NOT NULL CHECK(status IN ('Upcoming','Active','Completed')),
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(term_name,academic_year), CHECK(end_date>start_date)
);
CREATE TABLE students (
 student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
 student_number VARCHAR(30) NOT NULL UNIQUE,
 department_id INTEGER NOT NULL REFERENCES departments(department_id),
 date_of_birth DATE, gender VARCHAR(30), phone_number VARCHAR(30),
 address TEXT, enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE lecturers (
 lecturer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
 staff_number VARCHAR(30) NOT NULL UNIQUE,
 department_id INTEGER NOT NULL REFERENCES departments(department_id),
 qualification VARCHAR(150), specialization VARCHAR(150),
 phone_number VARCHAR(30), hire_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE administrators (
 admin_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
 admin_number VARCHAR(30) NOT NULL UNIQUE,
 department_id INTEGER REFERENCES departments(department_id),
 admin_level VARCHAR(50) NOT NULL, appointment_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE courses (
 course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 course_code VARCHAR(30) NOT NULL UNIQUE, course_name VARCHAR(150) NOT NULL,
 description TEXT, department_id INTEGER NOT NULL REFERENCES departments(department_id),
 lecturer_id INTEGER NOT NULL REFERENCES lecturers(lecturer_id),
 term_id INTEGER NOT NULL REFERENCES academic_terms(term_id),
 credit_hours INTEGER NOT NULL CHECK(credit_hours>0),
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE enrollments (
 enrollment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 student_id INTEGER NOT NULL REFERENCES students(student_id),
 course_id INTEGER NOT NULL REFERENCES courses(course_id),
 enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
 status VARCHAR(20) NOT NULL DEFAULT 'Enrolled'
 CHECK(status IN ('Enrolled','Dropped','Completed')),
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(student_id,course_id)
);
CREATE TABLE learning_materials (
 material_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 course_id INTEGER NOT NULL REFERENCES courses(course_id),
 lecturer_id INTEGER NOT NULL REFERENCES lecturers(lecturer_id),
 title VARCHAR(200) NOT NULL, description TEXT,
 file_name VARCHAR(255) NOT NULL, file_path TEXT NOT NULL,
 file_type VARCHAR(80), uploaded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE assignments (
 assignment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 course_id INTEGER NOT NULL REFERENCES courses(course_id),
 lecturer_id INTEGER NOT NULL REFERENCES lecturers(lecturer_id),
 title VARCHAR(200) NOT NULL, description TEXT,
 total_marks NUMERIC(8,2) NOT NULL CHECK(total_marks>0),
 due_date TIMESTAMP NOT NULL, attachment_path TEXT,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 status VARCHAR(20) NOT NULL DEFAULT 'Published'
 CHECK(status IN ('Draft','Published','Closed'))
);
CREATE TABLE submissions (
 submission_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 assignment_id INTEGER NOT NULL REFERENCES assignments(assignment_id),
 student_id INTEGER NOT NULL REFERENCES students(student_id),
 attempt_number INTEGER NOT NULL DEFAULT 1 CHECK(attempt_number>0),
 submission_text TEXT, file_name VARCHAR(255), file_path TEXT,
 submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 status VARCHAR(30) NOT NULL DEFAULT 'Submitted',
 CHECK(NULLIF(BTRIM(COALESCE(submission_text,'')),'') IS NOT NULL
    OR NULLIF(BTRIM(COALESCE(file_path,'')),'') IS NOT NULL),
 UNIQUE(assignment_id,student_id,attempt_number)
);
CREATE TABLE results (
 result_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 submission_id INTEGER NOT NULL UNIQUE REFERENCES submissions(submission_id),
 lecturer_id INTEGER NOT NULL REFERENCES lecturers(lecturer_id),
 marks_obtained NUMERIC(8,2) NOT NULL CHECK(marks_obtained>=0),
 feedback TEXT, graded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE announcements (
 announcement_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 user_id INTEGER NOT NULL REFERENCES users(user_id),
 course_id INTEGER REFERENCES courses(course_id),
 title VARCHAR(200) NOT NULL, message TEXT NOT NULL,
 target_audience VARCHAR(30) NOT NULL CHECK(target_audience IN ('Everyone','Students','Lecturers')),
 published_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 status VARCHAR(20) NOT NULL DEFAULT 'Published' CHECK(status IN ('Draft','Published','Archived'))
);
CREATE TABLE notifications (
 notification_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 user_id INTEGER NOT NULL REFERENCES users(user_id),
 title VARCHAR(200) NOT NULL, message TEXT NOT NULL,
 notification_type VARCHAR(50) NOT NULL, is_read BOOLEAN NOT NULL DEFAULT FALSE,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, read_at TIMESTAMP,
 CHECK((is_read=FALSE AND read_at IS NULL) OR is_read=TRUE)
);
