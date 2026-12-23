-- Nümunə məlumatlar (uydurmadır). schema.sql-dən sonra işlədilir.
SET client_encoding = 'UTF8';

INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'C korpusu'),
(5, 'Dillər',           'D korpusu');

INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',   1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva',   2),
(4, 'V. Nağıyev',   2),
(5, 'F. Quliyev',   3),
(6, 'A. Zeynallı',  3),
(7, 'S. Mahmudova', 4),
(8, 'T. Axundova',  5);

-- S116 heç bir kursa yazılmayıb
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',   'aysel@uni.edu'),
('S102', 'Tural Kərimov',     'tural@uni.edu'),
('S103', 'Leyla Hüseynova',   'leyla@uni.edu'),
('S104', 'Nigar Əsgərova',    'nigar@uni.edu'),
('S105', 'Elvin Rzayev',      'elvin@uni.edu'),
('S106', 'Günel Abbasova',    'gunel@uni.edu'),
('S107', 'Orxan Vəliyev',     'orxan@uni.edu'),
('S108', 'Səbinə Qasımova',   'sabina@uni.edu'),
('S109', 'Murad Babayev',     'murad@uni.edu'),
('S110', 'Fidan İbrahimova',  'fidan@uni.edu'),
('S111', 'Kamran Nəsirov',    'kamran@uni.edu'),
('S112', 'Zəhra Cəfərova',    'zahra@uni.edu'),
('S113', 'Rəşad Mustafayev',  'rashad@uni.edu'),
('S114', 'Aytac Süleymanova', 'aytac@uni.edu'),
('S115', 'İlkin Ağayev',      'ilkin@uni.edu'),
('S116', 'Cavid Şirinov',     'cavid@uni.edu');

INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-218-4407'),
('S105', '055-731-0926'),
('S106', '070-540-1183'), ('S106', '050-902-6615'),
('S107', '051-467-3829'),
('S108', '077-385-2041'),
('S109', '055-619-7750'),
('S110', '050-874-3312'),
('S112', '070-156-9048'), ('S112', '012-493-2207'),
('S113', '055-283-6174'),
('S114', '051-790-4536'),
('S116', '077-341-8892');

-- ECON210 İqtisadiyyat kursudur, amma onu Riyaziyyat müəllimi aparır
-- PHYS230-a hələ heç kim yazılmayıb
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş',   4, 1, 1),
('CS205',   'Verilənlər bazası',         3, 1, 2),
('CS220',   'Alqoritmlər',               5, 1, 1),
('CS310',   'Kompüter şəbəkələri',       4, 1, 2),
('MATH110', 'Riyazi analiz',             5, 2, 4),
('MATH201', 'Xətti cəbr',                3, 2, 3),
('ECON110', 'Mikroiqtisadiyyat',         3, 3, 5),
('ECON210', 'İqtisadi statistika',       4, 3, 3),
('ECON305', 'Maliyyə bazarları',         3, 3, 6),
('PHYS101', 'Ümumi fizika',              4, 4, 7),
('PHYS230', 'Kvant mexanikasına giriş',  4, 4, 7),
('LANG105', 'Akademik yazı',             2, 5, 8);

INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
-- Yaz 2026
('S101', 'MATH110', 'Yaz 2026', 84),
('S101', 'LANG105', 'Yaz 2026', 93),
('S102', 'MATH110', 'Yaz 2026', 58),
('S103', 'ECON110', 'Yaz 2026', 82),
('S103', 'LANG105', 'Yaz 2026', 90),
('S104', 'CS101',   'Yaz 2026', 88),
('S104', 'MATH110', 'Yaz 2026', 79),
('S105', 'CS101',   'Yaz 2026', 43),
('S105', 'PHYS101', 'Yaz 2026', 61),
('S106', 'ECON110', 'Yaz 2026', 95),
('S107', 'PHYS101', 'Yaz 2026', 72),
('S108', 'LANG105', 'Yaz 2026', 87),
('S109', 'CS101',   'Yaz 2026', 76),
('S110', 'ECON110', 'Yaz 2026', 69),
('S112', 'MATH110', 'Yaz 2026', 97),
('S113', 'PHYS101', 'Yaz 2026', 54),
-- Payız 2026 (S105 CS101 kursunu təkrar götürür)
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 89),
('S101', 'PHYS101', 'Payız 2026', 85),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'ECON210', 'Payız 2026', 91),
('S104', 'CS205',   'Payız 2026', 92),
('S104', 'CS220',   'Payız 2026', 81),
('S104', 'CS310',   'Payız 2026', 77),
('S104', 'MATH201', 'Payız 2026', 86),
('S104', 'LANG105', 'Payız 2026', 94),
('S105', 'CS101',   'Payız 2026', 67),
('S105', 'MATH201', 'Payız 2026', 52),
('S106', 'ECON210', 'Payız 2026', 90),
('S106', 'ECON305', 'Payız 2026', 87),
('S106', 'LANG105', 'Payız 2026', 96),
('S107', 'CS205',   'Payız 2026', 70),
('S107', 'CS310',   'Payız 2026', 64),
('S108', 'ECON110', 'Payız 2026', 83),
('S108', 'ECON305', 'Payız 2026', 75),
('S109', 'CS205',   'Payız 2026', 80),
('S109', 'CS220',   'Payız 2026', 73),
('S109', 'CS310',   'Payız 2026', 85),
('S109', 'MATH110', 'Payız 2026', 68),
('S110', 'ECON210', 'Payız 2026', 74),
('S111', 'CS101',   'Payız 2026', 59),
('S111', 'PHYS101', 'Payız 2026', 63),
('S112', 'CS205',   'Payız 2026', 98),
('S112', 'CS220',   'Payız 2026', 94),
('S112', 'MATH201', 'Payız 2026', 99),
('S113', 'CS101',   'Payız 2026', 71),
('S114', 'ECON110', 'Payız 2026', 78),
('S114', 'LANG105', 'Payız 2026', NULL),
('S115', 'CS101',   'Payız 2026', 82);
