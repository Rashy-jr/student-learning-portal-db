
INSERT INTO users(first_name,last_name,email,password_hash,role) VALUES
('Abdul','Kallon','abdul@student.com','SET_USING_set_demo_passwords.py','student'),
('Samuel','Kamara','samuel@student.com','SET_USING_set_demo_passwords.py','student'),
('Mary','Conteh','mary@student.com','SET_USING_set_demo_passwords.py','student'),
('John','Bangura','john@lecturer.com','SET_USING_set_demo_passwords.py','lecturer'),
('Sarah','Koroma','sarah@lecturer.com','SET_USING_set_demo_passwords.py','lecturer'),
('David','Johnson','david@admin.com','SET_USING_set_demo_passwords.py','administrator');
INSERT INTO departments(department_name,department_code,description) VALUES
('Information Technology','IT','Information Technology programmes'),
('Computer Science','CS','Computer Science programmes'),
('Business Administration','BA','Business and management programmes'),
('Creative Arts','CA','Creative arts programmes'),
('Media and Communication','MC','Media and communication programmes');
INSERT INTO academic_terms(term_name,academic_year,start_date,end_date,status) VALUES
('Semester 1','2026/2027','2026-09-01','2027-01-15','Active'),
('Semester 2','2026/2027','2027-02-01','2027-06-15','Upcoming'),
('Semester 1','2025/2026','2025-09-01','2026-01-15','Completed');
INSERT INTO students(user_id,student_number,department_id,date_of_birth,gender,phone_number,address) VALUES
(1,'STU001',1,'2005-09-24','Male','076000001','Freetown'),
(2,'STU002',2,'2004-05-12','Male','076000002','Freetown'),
(3,'STU003',3,'2005-03-18','Female','076000003','Freetown');
INSERT INTO lecturers(user_id,staff_number,department_id,qualification,specialization,phone_number) VALUES
(4,'LEC001',1,'MSc IT','Database Systems','077000001'),
(5,'LEC002',2,'MSc CS','Software Development','077000002');
INSERT INTO administrators(user_id,admin_number,department_id,admin_level) VALUES (6,'ADM001',1,'Super Admin');
INSERT INTO courses(course_code,course_name,description,department_id,lecturer_id,term_id,credit_hours) VALUES
('IT101','Database Systems','Relational database design and SQL',1,1,1,3),
('IT102','Object-Oriented Programming','Object-oriented programming with Python',1,1,1,3),
('CS101','Software Development','Software development principles',2,2,1,3),
('BA101','Business Management','Introduction to business management',3,2,1,3);
INSERT INTO enrollments(student_id,course_id,enrollment_date,status) VALUES
(1,1,'2026-09-10','Enrolled'),(1,2,'2026-09-10','Enrolled'),
(2,1,'2026-09-11','Enrolled'),(2,3,'2026-09-11','Enrolled'),
(3,1,'2026-09-12','Enrolled'),(3,4,'2026-09-12','Enrolled');
INSERT INTO learning_materials(course_id,lecturer_id,title,description,file_name,file_path,file_type) VALUES
(1,1,'Database Introduction','Introduction to relational databases','database_intro.pdf','assets/uploads/lecturer_materials/database_intro.pdf','PDF'),
(1,1,'SQL Fundamentals','Basic SQL learning material','sql_fundamentals.pdf','assets/uploads/lecturer_materials/sql_fundamentals.pdf','PDF'),
(2,1,'Python OOP Notes','Classes and objects','python_oop.pdf','assets/uploads/lecturer_materials/python_oop.pdf','PDF'),
(3,2,'Software Development Notes','Software development overview','software_dev.pdf','assets/uploads/lecturer_materials/software_dev.pdf','PDF');
INSERT INTO assignments(course_id,lecturer_id,title,description,total_marks,due_date,status) VALUES
(1,1,'Database Design Project','Design a relational database',100,'2026-12-20 23:59','Published'),
(1,1,'SQL Practical Exercise','Complete SQL practical tasks',50,'2026-12-15 23:59','Published'),
(2,1,'Python OOP Project','Develop an object-oriented application',100,'2026-12-22 23:59','Published'),
(3,2,'Software Development Report','Prepare a software development report',100,'2026-12-18 23:59','Published');
INSERT INTO submissions(assignment_id,student_id,attempt_number,submission_text,file_name,file_path,status) VALUES
(1,1,1,'Database design report submitted','abdul_database.pdf','uploads/submissions/abdul_database.pdf','Submitted'),
(1,2,1,'Database design report submitted','samuel_database.pdf','uploads/submissions/samuel_database.pdf','Submitted'),
(3,1,1,'Python OOP project submitted','abdul_oop.zip','uploads/submissions/abdul_oop.zip','Submitted'),
(2,3,1,'SQL practical answers submitted','mary_sql.pdf','uploads/submissions/mary_sql.pdf','Submitted');
INSERT INTO results(submission_id,lecturer_id,marks_obtained,feedback) VALUES
(1,1,85,'Excellent work'),(2,1,78,'Good work'),
(3,1,90,'Very good implementation'),(4,1,42,'Good understanding of SQL');
INSERT INTO announcements(user_id,course_id,title,message,target_audience,status) VALUES
(6,NULL,'Welcome to SLP','Welcome to the Student Learning Portal.','Everyone','Published'),
(4,1,'Database Class Update','Review the latest database learning materials.','Students','Published'),
(5,3,'Software Development Notice','Assignment guidance is available.','Students','Published');
INSERT INTO notifications(user_id,title,message,notification_type,is_read) VALUES
(1,'Welcome','Welcome to the Student Learning Portal.','General',FALSE),
(1,'New Assignment','A new assignment is available.','Assignment',FALSE),
(2,'Welcome','Welcome to the Student Learning Portal.','General',FALSE),
(3,'Result Available','Your SQL practical result is available.','Result',TRUE),
(4,'New Submission','A student submitted coursework.','Submission',FALSE);
