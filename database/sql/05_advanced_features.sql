CREATE OR REPLACE VIEW vw_course_details AS
SELECT c.course_id,c.course_code,c.course_name,c.description,d.department_name,
       c.credit_hours,lu.first_name || ' ' || lu.last_name AS lecturer_name,
       t.term_name,t.academic_year
FROM courses c JOIN departments d ON d.department_id=c.department_id
JOIN lecturers l ON l.lecturer_id=c.lecturer_id
JOIN users lu ON lu.user_id=l.user_id
JOIN academic_terms t ON t.term_id=c.term_id;

CREATE INDEX IF NOT EXISTS idx_enrollments_student ON enrollments(student_id);
CREATE INDEX IF NOT EXISTS idx_enrollments_course ON enrollments(course_id);
CREATE INDEX IF NOT EXISTS idx_materials_course ON learning_materials(course_id);
CREATE INDEX IF NOT EXISTS idx_assignments_course ON assignments(course_id);
CREATE INDEX IF NOT EXISTS idx_submissions_student ON submissions(student_id);
CREATE INDEX IF NOT EXISTS idx_submissions_assignment ON submissions(assignment_id);
CREATE INDEX IF NOT EXISTS idx_notifications_user ON notifications(user_id);

CREATE OR REPLACE FUNCTION fn_student_average_marks(p_student_id INTEGER)
RETURNS NUMERIC(8,2) LANGUAGE SQL STABLE AS $$
 SELECT ROUND(AVG(r.marks_obtained),2)
 FROM results r JOIN submissions s ON s.submission_id=r.submission_id
 WHERE s.student_id=p_student_id;
$$;

CREATE OR REPLACE FUNCTION fn_validate_result_marks()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
DECLARE v_total NUMERIC(8,2);
BEGIN
 SELECT a.total_marks INTO v_total
 FROM submissions s JOIN assignments a ON a.assignment_id=s.assignment_id
 WHERE s.submission_id=NEW.submission_id;
 IF v_total IS NULL THEN RAISE EXCEPTION 'Submission % does not exist',NEW.submission_id; END IF;
 IF NEW.marks_obtained>v_total THEN
   RAISE EXCEPTION 'Marks (%) cannot exceed assignment total (%)',NEW.marks_obtained,v_total;
 END IF;
 RETURN NEW;
END; $$;

DROP TRIGGER IF EXISTS trg_validate_result_marks ON results;
CREATE TRIGGER trg_validate_result_marks
BEFORE INSERT OR UPDATE OF submission_id,marks_obtained ON results
FOR EACH ROW EXECUTE FUNCTION fn_validate_result_marks();

CREATE OR REPLACE PROCEDURE sp_record_result(
 p_submission_id INTEGER,p_lecturer_id INTEGER,p_marks_obtained NUMERIC,p_feedback TEXT
) LANGUAGE plpgsql AS $$
DECLARE v_assigned_lecturer INTEGER; v_total NUMERIC(8,2);
BEGIN
 SELECT a.lecturer_id,a.total_marks INTO v_assigned_lecturer,v_total
 FROM submissions s JOIN assignments a ON a.assignment_id=s.assignment_id
 WHERE s.submission_id=p_submission_id;
 IF NOT FOUND THEN RAISE EXCEPTION 'Submission % does not exist',p_submission_id; END IF;
 IF v_assigned_lecturer<>p_lecturer_id THEN
   RAISE EXCEPTION 'Lecturer % is not assigned to this assignment',p_lecturer_id;
 END IF;
 IF p_marks_obtained<0 OR p_marks_obtained>v_total THEN
   RAISE EXCEPTION 'Marks must be between 0 and %',v_total;
 END IF;
 INSERT INTO results(submission_id,lecturer_id,marks_obtained,feedback,graded_at)
 VALUES(p_submission_id,p_lecturer_id,p_marks_obtained,p_feedback,CURRENT_TIMESTAMP)
 ON CONFLICT(submission_id) DO UPDATE SET
 lecturer_id=EXCLUDED.lecturer_id,marks_obtained=EXCLUDED.marks_obtained,
 feedback=EXCLUDED.feedback,graded_at=CURRENT_TIMESTAMP;
END; $$;

-- Examples: SELECT * FROM vw_course_details;
-- SELECT fn_student_average_marks(1);
-- CALL sp_record_result(1,1,85,'Updated feedback');
