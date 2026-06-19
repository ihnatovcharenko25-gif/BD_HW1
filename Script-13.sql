CREATE DATABASE PA01;



DROP TABLE IF EXISTS deadlines;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS teachers;

CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    teacher_id INT,
    length_in_weeks INT,
    status VARCHAR(20),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT
);

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    student_id INT,
    email VARCHAR(100),
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

CREATE TABLE deadlines (
    account_id INT,
    course_id INT,
    status VARCHAR(20) CHECK (status IN ('not missed', 'missed')),
    PRIMARY KEY (account_id, course_id),
    FOREIGN KEY (account_id) REFERENCES accounts(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);



--------------------------------------------------------------------------------------------





INSERT INTO teachers (id, full_name) VALUES
(1, 'Vadym Yaremenko'),
(2, 'Serhii Yakovlev'),
(3, 'Skakun Ostap'),
(4, 'Valentyna Vlasenko');

INSERT INTO courses (id, teacher_id, length_in_weeks, status) VALUES
(101, 1, 12, 'in progress'),
(102, 2, 8, 'ended'),
(103, 3, 10, 'in progress'),
(104, 4, 8, 'in progress');

INSERT INTO students (id, full_name, age) VALUES
(1, 'Alice Smith', 20),
(2, 'Bob Jones', 22),
(3, 'Charlie Brown', 19),
(4, 'Diana Prince', 23),
(5, 'Evan Wright', 21);

INSERT INTO accounts (id, student_id, email, course_id) VALUES
(501, 1, 'alice.smith@uni.edu', 101),
(502, 2, 'bob.jones@uni.edu', 101),
(503, 3, 'charlie.b@uni.edu', 102),
(504, 4, 'diana.p@uni.edu', 103),
(505, 5, 'evan.w@uni.edu', 104),
(506, 1, 'alice.alt@uni.edu', 103);

INSERT INTO deadlines (account_id, course_id, status) VALUES
(501, 101, 'not missed'),
(502, 101, 'missed'),
(503, 102, 'not missed'),
(504, 103, 'not missed'),
(505, 104, 'missed'),
(506, 103, 'not missed');





----------------------------------------------------------------------------------------------------------------------------------------




WITH long_courses_wo_skips AS (
    SELECT 
        t.full_name AS teacher_name,
        s.full_name AS student_name,
        s.age
    FROM students s
    INNER JOIN accounts a ON s.id = a.student_id
    INNER JOIN deadlines d ON a.id = d.account_id AND a.course_id = d.course_id
    INNER JOIN courses c ON a.course_id = c.id
    INNER JOIN teachers t ON c.teacher_id = t.id
    WHERE c.status = 'in progress' 
      AND c.length_in_weeks >= 10
      AND d.status = 'not missed'
)
SELECT 
    teacher_name,
    COUNT(student_name) AS intime_students_count,
    ROUND(AVG(age), 2) AS avg_student_age
FROM long_courses_wo_skips
GROUP BY teacher_name
UNION ALL
--Я не придумав що запихнути в UNION ALL, тому тут інформативний вивід "Чи є інфа по status = ended курсам"
SELECT 
    'No long courses ended' AS teacher_name,
    0 AS intime_students_count,
    0.00 AS avg_student_age
WHERE NOT EXISTS (
    SELECT 1 FROM courses WHERE status = 'ended' AND length_in_weeks >= 10
)
ORDER BY intime_students_count DESC;




