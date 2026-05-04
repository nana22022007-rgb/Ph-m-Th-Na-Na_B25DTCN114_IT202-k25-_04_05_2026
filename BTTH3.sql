USE EduProDB;

SELECT 
    t.full_name AS 'Tên Giảng Viên', 
    COUNT(c.id) AS 'Số lượng khóa học'
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name AS 'Tên Khóa Học', 
    COUNT(e.student_id) * c.tuition_fee AS 'Tổng Doanh Thu'
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;


SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    COUNT(e.course_id) AS 'Số lượng môn học'
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name AS 'Tên Khóa Học', 
    ROUND(AVG(e.score), 2) AS 'Điểm Trung Bình'
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL 
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;