CREATE DATABASE PA01;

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





-- Insert Teachers
INSERT INTO teachers (id, full_name) VALUES
(1, 'Dr. Alan Turing'),
(2, 'Prof. Grace Hopper'),
(3, 'Barbara Liskov'),
(4, 'Ada Lovelace');

-- Insert Courses
INSERT INTO courses (id, teacher_id, length_in_weeks, status) VALUES
(101, 1, 12, 'in progress'),
(102, 2, 8, 'ended'),
(103, 3, 16, 'in progress'),
(104, 4, 10, 'in progress');

-- Insert Students
INSERT INTO students (id, full_name, age) VALUES
(1, 'Alice Smith', 20),
(2, 'Bob Jones', 22),
(3, 'Charlie Brown', 19),
(4, 'Diana Prince', 23),
(5, 'Evan Wright', 21);

-- Insert Accounts
INSERT INTO accounts (id, student_id, email, course_id) VALUES
(501, 1, 'alice.smith@uni.edu', 101),
(502, 2, 'bob.jones@uni.edu', 101),
(503, 3, 'charlie.b@uni.edu', 102),
(504, 4, 'diana.p@uni.edu', 103),
(505, 5, 'evan.w@uni.edu', 104),
(506, 1, 'alice.alt@uni.edu', 103);

-- Insert Deadlines
INSERT INTO deadlines (account_id, course_id, status) VALUES
(501, 101, 'not missed'),
(502, 101, 'missed'),
(503, 102, 'not missed'),
(504, 103, 'not missed'),
(505, 104, 'missed'),
(506, 103, 'not missed');





----------------------------------------------------------------------------------------------------------------------------------------





