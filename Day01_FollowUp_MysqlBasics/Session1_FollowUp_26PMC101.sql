USE college_db;

-- Insert additional departments
INSERT IGNORE INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D'),
('Commerce', 'Block E');


-- Retrieve existing department IDs
SET @science_id = (
    SELECT department_id FROM department
    WHERE department_name = 'Science'
);

SET @arts_id = (
    SELECT department_id FROM department
    WHERE department_name = 'Arts'
);

SET @commerce_id = (
    SELECT department_id FROM department
    WHERE department_name = 'Commerce'
);


-- Insert additional students
INSERT IGNORE INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', @science_id),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', @arts_id),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', @science_id),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', @commerce_id);


-- Insert courses
USE college_db;
INSERT INTO course (course_name, course_code, course_duration, fees, course_status, department_id)
VALUES
('BSc Computer Science','bcs', 3,20000, 'Active',1),
('BCom','bm' ,3, 20000,'Active',2),
('BA English','bae', 3,20000, 'Active',1);
select * from course;
select * from department;
select * from student;
-- Display all records
SELECT * FROM department;

SELECT * FROM student;

SELECT * FROM course;

-- =====================================================
-- PART B: MODIFYING DATA (UPDATE & DELETE)
-- =====================================================

-- Exercise 1: Update a single record
UPDATE student
SET department_id = 2
WHERE student_id = 2;

-- Exercise 2: Increase all course fees by 10%
UPDATE course
SET fees = fees * 1.10;
SET SQL_SAFE_UPDATES = 0;

-- Exercise 3: Delete Amit Singh's record
DELETE FROM student
WHERE student_name = 'Amit Singh';

-- Exercise 4: Safe delete practice
-- Attempt to delete Science department
-- This may fail because students reference department_id = 3.
DELETE FROM department
WHERE department_id = 3;


-- =====================================================
-- PART C: ALTERING TABLE STRUCTURE
-- =====================================================

-- Exercise 5: Add phone_number column
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- Exercise 6: Modify student_name column
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

-- Exercise 7: Drop building column
ALTER TABLE department
DROP COLUMN building;


-- =====================================================
-- PART D: QUERYING DATA
-- =====================================================

-- Exercise 8: Students older than 20 in department 1
SELECT *
FROM student
WHERE age >= 20 AND department_id = 1;

-- Exercise 9: Find students with Gmail addresses
SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sort students by admission date (newest first)
SELECT *
FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Total number of students
SELECT COUNT(*) AS total_students
FROM student;

-- Exercise 11: Average age of students
SELECT AVG(age) AS average_age
FROM student;

-- Exercise 12: Number of students in each department
SELECT department_id, COUNT(*) AS student_count
FROM student
GROUP BY department_id;

-- Exercise 13: INNER JOIN student and department tables
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


-- =====================================================
-- END OF FOLLOW-UP EXERCISE
-- ===================================================
select * from student;