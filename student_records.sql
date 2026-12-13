CREATE DATABASE IF NOT EXISTS student_records;
USE student_records;

DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(80) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(80) NOT NULL,
    fee DECIMAL(8,2) NOT NULL
);

CREATE TABLE enrolments (
    enrolment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1,'Aarav Sharma','Kolkata'),
(2,'Diya Das','Delhi'),
(3,'Kabir Roy','Mumbai'),
(4,'Meera Sen','Kolkata'),
(5,'Arjun Patel','Pune');

INSERT INTO courses VALUES
(101,'Java Programming',5000.00),
(102,'SQL Fundamentals',3000.00),
(103,'Python Basics',4000.00);

INSERT INTO enrolments VALUES
(1,1,101,'2025-01-10','Active'),
(2,1,102,'2025-01-12','Active'),
(3,2,102,'2025-01-15','Completed'),
(4,3,103,'2025-02-01','Active'),
(5,4,101,'2025-02-05','Active'),
(6,5,103,'2025-02-10','Completed');

-- 1. Display all students
SELECT * FROM students;

-- 2. Find students from Kolkata
SELECT * FROM students WHERE city='Kolkata';

-- 3. Display student names with their courses
SELECT s.student_name, c.course_name, e.status
FROM enrolments e
JOIN students s ON e.student_id=s.student_id
JOIN courses c ON e.course_id=c.course_id;

-- 4. Count enrolments in each course
SELECT c.course_name, COUNT(e.enrolment_id) AS total_students
FROM courses c
LEFT JOIN enrolments e ON c.course_id=e.course_id
GROUP BY c.course_id,c.course_name;

-- 5. Find students enrolled in more than one course
SELECT s.student_name, COUNT(e.course_id) AS course_count
FROM students s
JOIN enrolments e ON s.student_id=e.student_id
GROUP BY s.student_id,s.student_name
HAVING COUNT(e.course_id)>1;

-- 6. Update a student's city
UPDATE students SET city='Bengaluru' WHERE student_id=5;

-- 7. Change an enrolment status
UPDATE enrolments SET status='Completed' WHERE enrolment_id=1;

-- 8. Find courses with fee above 3500
SELECT * FROM courses WHERE fee>3500;

-- 9. Total course fees for each enrolment (simple revenue estimate)
SELECT c.course_name, COUNT(e.enrolment_id)*c.fee AS enrolled_fee_total
FROM courses c
LEFT JOIN enrolments e ON c.course_id=e.course_id
GROUP BY c.course_id,c.course_name,c.fee;
