USE EduProDB;

SELECT 
    c.id AS 'Mã Khóa Học',
    c.course_name AS 'Tên Khóa Học', 
    t.full_name AS 'Tên Giảng Viên'
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT 
    id AS 'Mã SV', 
    full_name AS 'Tên Sinh Viên', 
    date_of_birth AS 'Ngày Sinh', 
    gender AS 'Giới Tính'
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    s.id AS 'Mã SV', 
    e.score AS 'Điểm Thi'
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    c.course_name AS 'Tên Khóa Học', 
    t.full_name AS 'Tên Giảng Viên'
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;