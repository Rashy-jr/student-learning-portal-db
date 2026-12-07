-- Run after schema, seed data and advanced features have been installed.
-- Required application table count should be 14.
SELECT COUNT(*) AS application_table_count
FROM information_schema.tables
WHERE table_schema='public' AND table_type='BASE TABLE'
AND table_name IN ('users','students','lecturers','administrators','departments',
'academic_terms','courses','enrollments','learning_materials','assignments',
'submissions','results','announcements','notifications');

-- Sample record counts.
SELECT 'users' table_name,COUNT(*) row_count FROM users
UNION ALL SELECT 'students',COUNT(*) FROM students
UNION ALL SELECT 'lecturers',COUNT(*) FROM lecturers
UNION ALL SELECT 'administrators',COUNT(*) FROM administrators
UNION ALL SELECT 'departments',COUNT(*) FROM departments
UNION ALL SELECT 'academic_terms',COUNT(*) FROM academic_terms
UNION ALL SELECT 'courses',COUNT(*) FROM courses
UNION ALL SELECT 'enrollments',COUNT(*) FROM enrollments
UNION ALL SELECT 'learning_materials',COUNT(*) FROM learning_materials
UNION ALL SELECT 'assignments',COUNT(*) FROM assignments
UNION ALL SELECT 'submissions',COUNT(*) FROM submissions
UNION ALL SELECT 'results',COUNT(*) FROM results
UNION ALL SELECT 'announcements',COUNT(*) FROM announcements
UNION ALL SELECT 'notifications',COUNT(*) FROM notifications
ORDER BY table_name;

-- Expected zero rows: orphaned enrolments.
SELECT e.* FROM enrollments e
LEFT JOIN students s ON s.student_id=e.student_id
LEFT JOIN courses c ON c.course_id=e.course_id
WHERE s.student_id IS NULL OR c.course_id IS NULL;

-- Verify view, average function, indexes, trigger and procedure.
SELECT * FROM vw_course_details ORDER BY course_code;
SELECT s.student_id,u.first_name,u.last_name,fn_student_average_marks(s.student_id) average_marks
FROM students s JOIN users u ON u.user_id=s.user_id ORDER BY s.student_id;
SELECT indexname,tablename FROM pg_indexes WHERE schemaname='public'
AND indexname IN ('idx_enrollments_student','idx_enrollments_course','idx_materials_course',
'idx_assignments_course','idx_submissions_student','idx_submissions_assignment','idx_notifications_user')
ORDER BY indexname;
SELECT trigger_name,event_object_table FROM information_schema.triggers
WHERE trigger_schema='public' AND trigger_name='trg_validate_result_marks';
SELECT routine_name,routine_type FROM information_schema.routines
WHERE routine_schema='public'
AND routine_name IN ('fn_student_average_marks','fn_validate_result_marks','sp_record_result')
ORDER BY routine_name;

-- Expected zero rows: marks greater than assignment total.
SELECT r.result_id,r.marks_obtained,a.total_marks
FROM results r JOIN submissions s ON s.submission_id=r.submission_id
JOIN assignments a ON a.assignment_id=s.assignment_id
WHERE r.marks_obtained>a.total_marks;
