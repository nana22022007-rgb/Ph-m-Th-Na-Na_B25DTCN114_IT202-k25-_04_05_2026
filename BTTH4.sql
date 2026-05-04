USE EduProDB;

SELECT * 
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth 
    FROM students 
    WHERE id = 1
);


SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    s.id AS 'Mã SV', 
    e.score AS 'Điểm Thi'
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao tiếp' 
  AND e.score = (
      SELECT MAX(e2.score) 
      FROM enrollments e2
      JOIN courses c2 ON e2.course_id = c2.id
      WHERE c2.course_name = 'Tiếng Anh Giao tiếp'
  );

SELECT * 
FROM students s
WHERE NOT EXISTS (
    SELECT 1 
    FROM enrollments e 
    WHERE e.student_id = s.id
);

DELETE FROM enrollments 
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Triết học'
);

DELETE FROM courses 
WHERE course_name = 'Triết học';