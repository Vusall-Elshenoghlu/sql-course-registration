-- data.sql : nümunə məlumatlar (uydurma, amma real görünən)

SET NAMES utf8mb4;
USE course_registration;

INSERT INTO departments (dept_name, building) VALUES
('Kompüter elmləri', 'A korpusu'),
('Riyaziyyat',       'C korpusu'),
('İqtisadiyyat',     'B korpusu'),
('Fizika',           'D korpusu'),
('Xarici dillər',    'E korpusu');

INSERT INTO instructors (full_name, email, dept_id) VALUES
('Rəşad Həsənov',     'r.hasanov@uni.edu',   1),
('Nicat İsmayılov',   'n.ismayilov@uni.edu', 1),
('Səbinə Abbasova',   's.abbasova@uni.edu',  1),
('Lalə Əliyeva',      'l.aliyeva@uni.edu',   2),
('Tofiq Rzayev',      't.rzayev@uni.edu',    2),
('Fərid Quliyev',     'f.quliyev@uni.edu',   3),
('Günay Nəsirova',    'g.nasirova@uni.edu',  3),
('Elçin Babayev',     'e.babayev@uni.edu',   4),
('Könül Mehdiyeva',   'k.mehdiyeva@uni.edu', 5);

INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',  'aysel@uni.edu'),
('S102', 'Tural Kərimov',    'tural@uni.edu'),
('S103', 'Leyla Hüseynova',  'leyla@uni.edu'),
('S104', 'Murad Səfərov',    'murad@uni.edu'),
('S105', 'Nərmin Qasımova',  'narmin@uni.edu'),
('S106', 'Orxan Vəliyev',    'orxan@uni.edu'),
('S107', 'Zəhra Cəfərova',   'zahra@uni.edu'),
('S108', 'Kamran Hacıyev',   'kamran@uni.edu'),
('S109', 'Lamiə Bayramova',  'lamia@uni.edu'),
('S110', 'Elvin Mustafayev', 'elvin@uni.edu'),
('S111', 'Fidan Rəhimova',   'fidan@uni.edu'),
('S112', 'Rauf Novruzov',    'rauf@uni.edu'),
('S113', 'Günel İbrahimova', 'gunel@uni.edu'),
('S114', 'Samir Allahverdiyev', 'samir@uni.edu'),
('S115', 'Aytac Salmanova',  'aytac@uni.edu'),
('S116', 'Vüqar Əhmədov',    'vugar@uni.edu'),
('S117', 'Lalə Zeynalova',   'lale.z@uni.edu'),
('S118', 'Emil Şükürov',     'emil@uni.edu');   -- heç bir kursa yazılmayıb

INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-512-7781'),
('S105', '055-208-3412'), ('S105', '010-330-1290'),
('S106', '070-615-4402'),
('S107', '051-477-9013'),
('S108', '099-301-2256'),
('S109', '055-760-1184'),
('S110', '050-993-4027'),
('S111', '077-128-5530'), ('S111', '050-128-5531'),
('S112', '070-440-6619'),
('S113', '051-902-3375'),
('S114', '055-381-7742'),
('S115', '050-274-1196'),
('S116', '070-855-2063'),
('S117', '099-617-4480'),
('S118', '051-236-9915');

INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş',          4, 1, 1),
('CS205',   'Verilənlər bazası',                3, 1, 2),
('CS230',   'Alqoritmlər və verilənlər strukturu', 4, 1, 3),
('CS310',   'Kompüter şəbəkələri',              3, 1, 2),
('CS340',   'Maşın öyrənməsinə giriş',          5, 1, 3),  -- tələbəsi yoxdur
('MATH201', 'Xətti cəbr',                       3, 2, 4),
('MATH210', 'Diskret riyaziyyat',               4, 2, 5),
('MATH301', 'Ehtimal nəzəriyyəsi',              3, 2, 5),
('ECON110', 'Mikroiqtisadiyyat',                3, 3, 6),
('ECON220', 'Makroiqtisadiyyat',                3, 3, 7),
('PHYS101', 'Ümumi fizika',                     4, 4, 8),
('ENG105',  'Akademik ingilis dili',            2, 5, 9);

-- Yaz 2026
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'PHYS101', 'Yaz 2026', 76),
('S103', 'ECON110', 'Yaz 2026', 82),
('S104', 'ENG105',  'Yaz 2026', 80),
('S106', 'PHYS101', 'Yaz 2026', 45),
('S111', 'CS101',   'Yaz 2026', 42),
('S113', 'CS101',   'Yaz 2026', 68),
('S113', 'MATH201', 'Yaz 2026', 72),
('S113', 'ENG105',  'Yaz 2026', 85),
('S114', 'ECON110', 'Yaz 2026', 77),
('S114', 'MATH201', 'Yaz 2026', 64),
('S115', 'CS101',   'Yaz 2026', 88),
('S115', 'PHYS101', 'Yaz 2026', 81),
('S116', 'ECON220', 'Yaz 2026', 59),
('S116', 'ECON110', 'Yaz 2026', 62),
('S117', 'CS230',   'Yaz 2026', 94),
('S117', 'MATH210', 'Yaz 2026', 89);

-- Payız 2026
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'ENG105',  'Payız 2026', 88),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S102', 'MATH210', 'Payız 2026', 72),
('S102', 'CS230',   'Payız 2026', 70),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'MATH301', 'Payız 2026', 90),
('S103', 'CS101',   'Payız 2026', 84),
('S104', 'ECON110', 'Payız 2026', 74),
('S104', 'ECON220', 'Payız 2026', 69),
('S104', 'MATH201', 'Payız 2026', 61),
('S105', 'CS205',   'Payız 2026', 93),
('S105', 'CS230',   'Payız 2026', 89),
('S105', 'CS310',   'Payız 2026', 86),
('S105', 'MATH210', 'Payız 2026', 91),
('S106', 'PHYS101', 'Payız 2026', 58),   -- təkrar götürür
('S106', 'MATH201', 'Payız 2026', 66),
('S107', 'CS101',   'Payız 2026', 77),
('S107', 'ENG105',  'Payız 2026', 92),
('S108', 'ECON220', 'Payız 2026', 81),
('S108', 'ENG105',  'Payız 2026', 75),
('S108', 'MATH301', 'Payız 2026', 70),
('S109', 'CS310',   'Payız 2026', 79),
('S109', 'CS205',   'Payız 2026', 71),
('S110', 'PHYS101', 'Payız 2026', 83),
('S110', 'MATH210', 'Payız 2026', 80),
('S111', 'CS101',   'Payız 2026', 55),   -- təkrar götürür
('S111', 'MATH201', 'Payız 2026', 49),
('S112', 'ECON110', 'Payız 2026', 90),
('S112', 'ECON220', 'Payız 2026', 87);
