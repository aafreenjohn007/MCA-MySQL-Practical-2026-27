/*
Topic   : Constraint Testing
Purpose : Tests the database constraints
          using valid and invalid records.
*/

USE college_db;

-- Test 1: Insert a valid department
INSERT IGNORE INTO department (department_name)
VALUES ('Computer Science');

-- Get the department ID
SET @dept_id = (
    SELECT department_id FROM department
    WHERE department_name = 'Computer Science'
);

-- Test 2: Insert a valid student
INSERT IGNORE INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arjun', 'arjun@example.com', 21, '2026-12-02', @dept_id);

-- Test 3: Insert a valid course
INSERT IGNORE INTO course (course_name, credits, department_id)
VALUES ('Database Management', 4, @dept_id);

-- Display all records
SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;


/* INVALID RECORD TESTING */

/*
-- Test 4: UNIQUE constraint
-- Expected: Duplicate department name error

INSERT INTO department (department_name)
VALUES ('Computer Science');
*/

/*
-- Test 5: NOT NULL constraint
-- Expected: Department name cannot be NULL

INSERT INTO department (department_name)
VALUES (NULL);
*/

/*
-- Test 6: CHECK constraint
-- Expected: Age must be at least 18

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'rahul@example.com', 15, '2026-12-02', @dept_id);
*/

/*
-- Test 7: FOREIGN KEY constraint
-- Expected: Department does not exist

INSERT INTO course (course_name, credits, department_id)
VALUES ('Python Programming', 4, -1);
*/