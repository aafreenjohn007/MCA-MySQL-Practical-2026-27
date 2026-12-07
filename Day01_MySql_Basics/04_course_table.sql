/*
Topic   : Course Table Creation
Purpose : Stores college course information
*/

USE college_db;

CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL UNIQUE,
    
    course_code VARCHAR(40) UNIQUE NOT NULL,
    
    course_duration INT CHECK (course_duration > 0),

    fees INT CHECK (fees > 0),
	
    course_status VARCHAR(20) DEFAULT 'Active',

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
DESCRIBE course;