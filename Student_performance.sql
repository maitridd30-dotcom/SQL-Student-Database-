
-- PROJECT 1: STUDENT PERFORMANCE TRACKER

CREATE DATABASE student_tracker;
USE student_tracker;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(30),
    attendance INT,
    marks INT
);

INSERT INTO students VALUES
(1, 'Aarav', 'Data Science', 92, 85),
(2, 'Riya', 'Data Science', 78, 72),
(3, 'Kabir', 'Computer Science', 65, 58),
(4, 'Meera', 'Data Science', 88, 91),
(5, 'Ishaan', 'Computer Science', 55, 45),
(6, 'Anaya', 'Data Science', 96, 89);

-- 1. Display all students
SELECT * FROM students;

-- 2. Find students scoring above 80
SELECT * FROM students
WHERE marks > 80;

-- 3. Calculate average marks
SELECT AVG(marks) AS average_marks
FROM students;

-- 4. Find students with attendance below 75%
SELECT student_name, attendance
FROM students
WHERE attendance < 75;

-- 5. Display course-wise average marks
SELECT course, AVG(marks) AS average_marks
FROM students
GROUP BY course;

-- 6. Rank students by marks
SELECT student_name, marks
FROM students
ORDER BY marks DESC;

-- 7. Identify students needing support
SELECT student_name, marks, attendance
FROM students
WHERE marks < 50 OR attendance < 75;
