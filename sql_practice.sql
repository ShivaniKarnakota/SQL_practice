-- SQL Practice Portfolio
-- Database: MySQL 8+

CREATE DATABASE sql_practice;
USE sql_practice;

-- 1. Create Students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    city VARCHAR(50)
);

-- 2. Create Courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    fee DECIMAL(10,2)
);

-- 3. Create Enrollments table
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 4. Insert sample records
INSERT INTO students VALUES
(1, 'Arun', 21, 'Hyderabad'),
(2, 'Priya', 22, 'Bengaluru'),
(3, 'Rahul', 20, 'Chennai'),
(4, 'Sneha', 23, 'Hyderabad'),
(5, 'Kiran', 21, 'Mumbai');

INSERT INTO courses VALUES
(101, 'Java', 5000),
(102, 'Python', 4500),
(103, 'SQL', 3000),
(104, 'Web Development', 6000);

INSERT INTO enrollments VALUES
(1, 1, 101, '2026-01-10'),
(2, 2, 102, '2026-01-12'),
(3, 3, 103, '2026-01-15'),
(4, 1, 103, '2026-01-18'),
(5, 4, 104, '2026-01-20');

-- 5. SELECT queries
SELECT * FROM students;

SELECT student_name, city
FROM students;

SELECT *
FROM students
WHERE city = 'Hyderabad';

SELECT *
FROM students
WHERE age > 20;

SELECT *
FROM students
ORDER BY age ASC;

SELECT *
FROM students
ORDER BY age DESC;

-- 6. Aggregate functions
SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(age) AS average_age
FROM students;

SELECT MIN(age), MAX(age)
FROM students;

-- 7. GROUP BY and HAVING
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city;

SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
HAVING COUNT(*) > 1;

-- 8. INNER JOIN
SELECT students.student_name, courses.course_name
FROM students
INNER JOIN enrollments
ON students.student_id = enrollments.student_id
INNER JOIN courses
ON enrollments.course_id = courses.course_id;

-- 9. LEFT JOIN
SELECT students.student_name, courses.course_name
FROM students
LEFT JOIN enrollments
ON students.student_id = enrollments.student_id
LEFT JOIN courses
ON enrollments.course_id = courses.course_id;

-- 10. Course-wise enrollment count
SELECT courses.course_name,
       COUNT(enrollments.enrollment_id) AS total_enrollments
FROM courses
LEFT JOIN enrollments
ON courses.course_id = enrollments.course_id
GROUP BY courses.course_name;

-- 11. Subqueries
SELECT *
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);

SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id = (
        SELECT course_id
        FROM courses
        WHERE course_name = 'SQL'
    )
);

-- 12. INSERT, UPDATE and DELETE
INSERT INTO students
VALUES (6, 'Anjali', 22, 'Pune');

UPDATE students
SET city = 'Delhi'
WHERE student_id = 6;

DELETE FROM students
WHERE student_id = 6;
