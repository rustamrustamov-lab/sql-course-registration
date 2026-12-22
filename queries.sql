-- Q1: Bütün tələbələri ada görə sıralayın (A-Z).

SELECT student_id, student_name, email
FROM students
ORDER BY student_name ASC;

SELECT student_id, student_name, email
FROM students
ORDER BY student_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.

SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4;

-- Q3: Adı A hərfi ilə başlayan tələbələri tapın.

SELECT student_id, student_name
FROM students
WHERE student_name LIKE 'A%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı,
-- semestr və qiymətlə birlikdə göstərin.

SELECT s.student_name, c.course_title, e.semester, e.grade
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_code = e.course_code;

-- Q5: Hər kursu müəllimin adı və fakültənin adı
-- ilə birlikdə göstərin.

SELECT c.course_code, c.course_title,
       i.instructor_name, d.dept_name
FROM courses AS c
JOIN instructors AS i 
ON c.instructor_id = i.instructor_id
JOIN departments AS d 
ON c.dept_id = d.dept_id;

-- Q6: Hər kursdakı tələbələrin sayını göstərin,
-- 0 tələbəsi olan kurslar da daxil olmaqla.

SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses AS c
LEFT JOIN enrollments AS e
ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC;

-- Q7: Ən azı 3 tələbəsi olan kursların
-- orta qiymətini göstərin.

SELECT c.course_code,
       c.course_title,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses AS c
JOIN enrollments AS e
ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox
-- kurs götürən tələbələri tapın.

SELECT s.student_id,
       s.student_name,
       COUNT(*) AS course_count
FROM students AS s
JOIN enrollments AS e
ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;

-- Q9: Orta qiyməti bütün tələbələrin ümumi
-- orta qiymətindən yüksək olan tələbələri tapın.

SELECT s.student_id,
       s.student_name,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM students AS s
JOIN enrollments AS e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (
    SELECT AVG(grade)
    FROM enrollments
)
ORDER BY avg_grade DESC;


-- Q10: Hər tələbənin Payız 2026 semestrində
-- götürdüyü ümumi krediti çoxdan aza göstərin.

SELECT s.student_id,
       s.student_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
ON s.student_id = e.student_id
AND e.semester = 'Payız 2026'
LEFT JOIN courses AS c
ON c.course_code = e.course_code
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC;

-- Q11: Turalın CS101 kursu üzrə Payız 2026
-- qiymətini 65 baldan 85 bala dəyişin.

UPDATE enrollments
SET grade = 85
WHERE student_id = 'S102'
AND course_code = 'CS101'
AND semester = 'Payız 2026'
RETURNING *;

-- Q12: Samirin Payız 2026 semestrində ENG101
-- kursuna olan qeydiyyatını silin.

DELETE FROM enrollments
WHERE student_id = 'S108'
AND course_code = 'ENG101'
AND semester = 'Payız 2026'
RETURNING *;

SELECT COUNT(*) FROM enrollments;

