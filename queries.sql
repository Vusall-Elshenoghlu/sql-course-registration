-- queries.sql : Qeydiyyat ofisi üçün sorğular

SET NAMES utf8mb4;
USE course_registration;

-- Q1: Bütün tələbələri ada görə sırala (A → Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name;

-- Q2: Krediti 4 və daha çox olan kursları göstər.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı "L" hərfi ilə başlayan tələbələri tap.
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'L%';

-- Q4: Hər qeydiyyatı tələbə adı, kurs adı, semestr və qiymətlə göstər.
SELECT s.full_name, c.title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses  c ON c.course_code = e.course_code
ORDER BY e.semester, s.full_name;

-- Q5: Hər kursu müəllimin və fakültənin adı ilə göstər.
SELECT c.course_code, c.title, i.full_name AS instructor, d.dept_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id = c.dept_id
ORDER BY d.dept_name, c.course_code;

-- Q6: Hər kursdakı tələbə sayı (0 tələbəsi olan kurslar da daxil).
SELECT c.course_code, c.title, COUNT(e.enrollment_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;

-- Q7: Ən azı 3 tələbəsi olan kursların orta qiyməti.
SELECT c.course_code, c.title,
       COUNT(*)                AS students,
       ROUND(AVG(e.grade), 1)  AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(*) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələr.
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3;

-- Q9: Orta qiyməti ümumi orta qiymətdən yüksək olan tələbələr (alt sorğu).
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 1) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026-da götürdüyü ümumi kredit (çoxdan aza).
SELECT s.student_id, s.full_name, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c     ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: UPDATE – Orxan Vəliyevin Ümumi fizika qiyməti səhv yazılıb (58 → 63).
UPDATE enrollments
SET grade = 63
WHERE student_id = 'S106' AND course_code = 'PHYS101' AND semester = 'Payız 2026';

-- Q12: DELETE – Lamiə Bayramova Kompüter şəbəkələri kursundan çıxır.
DELETE FROM enrollments
WHERE student_id = 'S109' AND course_code = 'CS310' AND semester = 'Payız 2026';
