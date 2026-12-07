-- READ students with user and department data
SELECT s.student_id,s.student_number,u.first_name,u.last_name,u.email,d.department_name
FROM students s JOIN users u ON u.user_id=s.user_id
JOIN departments d ON d.department_id=s.department_id ORDER BY s.student_id;

-- READ courses with lecturer and department
SELECT c.course_code,c.course_name,d.department_name,
       lu.first_name || ' ' || lu.last_name AS lecturer_name
FROM courses c JOIN departments d ON d.department_id=c.department_id
JOIN lecturers l ON l.lecturer_id=c.lecturer_id
JOIN users lu ON lu.user_id=l.user_id ORDER BY c.course_code;

-- READ courses enrolled by student 1
SELECT u.first_name,u.last_name,c.course_code,c.course_name,e.status
FROM enrollments e JOIN students s ON s.student_id=e.student_id
JOIN users u ON u.user_id=s.user_id JOIN courses c ON c.course_id=e.course_id
WHERE s.student_id=1;

-- CREATE example (uncomment and change if required)
-- INSERT INTO departments(department_name,department_code,description)
-- VALUES('Cybersecurity','CYB','Cybersecurity programme');

-- UPDATE example (uncomment and change ID as required)
-- UPDATE users SET is_active=FALSE WHERE user_id=1;

-- DELETE example (uncomment only if no records reference this department)
-- DELETE FROM departments WHERE department_code='CYB';

-- READ results with assignment information
SELECT su.student_number,u.first_name,u.last_name,a.title,r.marks_obtained,
       a.total_marks,r.feedback,r.graded_at
FROM results r JOIN submissions sub ON sub.submission_id=r.submission_id
JOIN students su ON su.student_id=sub.student_id
JOIN users u ON u.user_id=su.user_id
JOIN assignments a ON a.assignment_id=sub.assignment_id;
