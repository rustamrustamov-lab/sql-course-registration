INSERT INTO departments (dept_id, dept_name, building)
VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat', 'C korpusu'),
    (3, 'İqtisadiyyat', 'B korpusu'),
    (4, 'Xarici dillər', 'D korpusu');

	INSERT INTO instructors (instructor_id, instructor_name, dept_id)
VALUES
    (11, 'Rəşad Həsənov', 1),
    (12, 'Namiq İsmayılov', 1),
    (13, 'Lalə Əliyeva', 2),
    (14, 'Fərid Quliyev', 3),
    (15, 'Sevda Əlizadə', 4),
    (16, 'Elçin Rzayev', 2),
    (17, 'Nigar Məlikova', 3);

	INSERT INTO students (student_id, student_name, email)
VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Murad İbrahimov', 'murad@example.edu'),
    ('S105', 'Nərmin Abbasova', 'nermin@example.edu'),
    ('S106', 'Orxan Qasımov', 'orxan@example.edu'),
    ('S107', 'Aydın Rzazadə', 'aydin@example.edu'),
    ('S108', 'Samir Əhmədli', 'samir@example.edu'),
    ('S109', 'Fidan Sadıqova', 'fidan@example.edu'),
    ('S110', 'Kamran Şirinov', 'kamran@example.edu'),
    ('S111', 'Ləman Əsədova', 'leman@example.edu'),
    ('S112', 'Rauf Babayev', 'rauf@example.edu'),
    ('S113', 'Ayan Hacıyeva', 'ayan@example.edu'),
    ('S114', 'Bəhruz Nəsirov', 'behruz@example.edu'),
    ('S115', 'Zəhra Mirzəyeva', 'zehra@example.edu'),
    ('S116', 'Günel Salmanlı', 'gunel@example.edu');

INSERT INTO student_phones (student_id, phone)
VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-101-0104'),
    ('S105', '055-101-0105'),
    ('S106', '070-101-0106'),
    ('S107', '051-101-0107'),
    ('S108', '077-101-0108'),
    ('S109', '050-101-0109'),
    ('S110', '055-101-0110'),
    ('S111', '070-101-0111'),
    ('S112', '051-101-0112'),
    ('S113', '077-101-0113'),
    ('S114', '050-101-0114'),
    ('S115', '055-101-0115');

	INSERT INTO courses 
(course_code, course_title, credits, instructor_id, dept_id)
VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 11, 1),
    ('CS205', 'Verilənlər bazası', 3, 12, 1),
    ('CS210', 'Alqoritmlər', 5, 11, 1),
    ('CS310', 'Veb proqramlaşdırma', 4, 12, 1),
    ('MATH201', 'Xətti cəbr', 3, 13, 2),
    ('MATH220', 'Ehtimal nəzəriyyəsi', 4, 16, 2),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 14, 3),
    ('ECON120', 'Makroiqtisadiyyat', 3, 17, 3),
    ('ECON240', 'İqtisadi statistika', 4, 16, 3),
    ('ENG101', 'Akademik ingilis dili', 2, 15, 4),
    ('ENG220', 'İşgüzar yazışma', 2, 15, 4);

	INSERT INTO enrollments 
(student_id, course_code, semester, grade)
VALUES

-- Yaz 2026
    ('S101', 'ECON110', 'Yaz 2026', 84),
    ('S101', 'ENG101', 'Yaz 2026', 93),
    ('S102', 'CS101', 'Yaz 2026', 48),
    ('S102', 'ENG101', 'Yaz 2026', 74),
    ('S103', 'ECON110', 'Yaz 2026', 82),
    ('S103', 'ENG101', 'Yaz 2026', 90),
    ('S104', 'CS101', 'Yaz 2026', 85),
    ('S105', 'MATH201', 'Yaz 2026', 89),
    ('S106', 'CS101', 'Yaz 2026', 73),
    ('S107', 'ECON110', 'Yaz 2026', 75),
    ('S108', 'ENG101', 'Yaz 2026', 81),
    ('S109', 'CS205', 'Yaz 2026', 92),
    ('S110', 'MATH201', 'Yaz 2026', 68),
    ('S111', 'CS101', 'Yaz 2026', 87),
    ('S112', 'ECON110', 'Yaz 2026', 60),
    ('S113', 'MATH201', 'Yaz 2026', 94),
    ('S114', 'CS101', 'Yaz 2026', 76),
    ('S115', 'ENG101', 'Yaz 2026', 88),

-- Payız 2026
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS205', 'Payız 2026', 89),
    ('S101', 'ECON120', 'Payız 2026', 86),
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'MATH201', 'Payız 2026', 71),
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'ECON120', 'Payız 2026', 87),
    ('S103', 'ECON240', 'Payız 2026', 90),
    ('S103', 'MATH220', 'Payız 2026', 93),
    ('S103', 'CS101', 'Payız 2026', 97),
    ('S104', 'CS205', 'Payız 2026', 80),
    ('S104', 'CS210', 'Payız 2026', 84),
    ('S104', 'MATH220', 'Payız 2026', 69),
    ('S105', 'MATH220', 'Payız 2026', 96),
    ('S105', 'ECON240', 'Payız 2026', 90),
    ('S106', 'CS210', 'Payız 2026', 72),
    ('S106', 'CS310', 'Payız 2026', 74),
    ('S107', 'ECON120', 'Payız 2026', 86),
    ('S107', 'ECON240', 'Payız 2026', 78),
    ('S108', 'CS101', 'Payız 2026', 63),
    ('S108', 'ENG101', 'Payız 2026', 92),
    ('S109', 'CS310', 'Payız 2026', 95),
    ('S109', 'CS210', 'Payız 2026', 88),
    ('S110', 'MATH220', 'Payız 2026', 70),
    ('S111', 'CS205', 'Payız 2026', 85),
    ('S111', 'CS210', 'Payız 2026', 92),
    ('S112', 'ECON120', 'Payız 2026', 66),
    ('S113', 'CS101', 'Payız 2026', 98),
    ('S113', 'ENG101', 'Payız 2026', 96),
    ('S114', 'CS205', 'Payız 2026', 81);



	