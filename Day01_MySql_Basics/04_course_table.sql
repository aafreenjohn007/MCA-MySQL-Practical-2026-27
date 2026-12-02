/*
Topic   : Course Table Creation
Purpose : Stores college course information
*/

USE college_db;

CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK (credits > 0),
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

DESCRIBE course;