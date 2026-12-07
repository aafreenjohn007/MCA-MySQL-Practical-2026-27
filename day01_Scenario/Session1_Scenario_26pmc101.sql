-- Creating the CityCare Hospital database

CREATE DATABASE IF NOT EXISTS citycare_db;

-- Selecting the database

USE citycare_db;


-- 1. Creating department table

CREATE TABLE IF NOT EXISTS department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    floor_number INT NOT NULL
);


-- 2. Creating doctor table

CREATE TABLE IF NOT EXISTS doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    doctor_name VARCHAR(40) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


-- 3. Creating patient table

CREATE TABLE IF NOT EXISTS patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(40) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(40) UNIQUE NOT NULL,
    blood_group VARCHAR(20) NOT NULL,
    CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);


-- 4. Creating appointment table

CREATE TABLE IF NOT EXISTS appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);


-- Checking all tables inside the selected database

SHOW TABLES;


-- Checking the structure of department table

DESCRIBE department;


-- Checking the structure of doctor table

DESCRIBE doctor;


-- Checking the structure of patient table

DESCRIBE patient;


-- Checking the structure of appointment table

DESCRIBE appointment;


-- Inserting two records into department table

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);


-- Inserting two records into doctor table
-- Department ID 1 for Cardiology and 2 for Pediatrics.

INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES
('REG101', 'Arun Kumar', 'Cardiologist', 'arun@citycare.com', 1),
('REG102', 'Meera Nair', 'Pediatrician', 'meera@citycare.com', 2);


-- Inserting two records into patient table

INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Das', '2000-05-15', '9876543210', 'O+'),
('Anjali Menon', '1998-08-20', '9876543211', 'A+');


-- Inserting two records into appointment table

INSERT INTO appointment (patient_id, doctor_id, appointment_datetime, status)
VALUES
(1, 1, '2026-12-10 10:00:00', 'Scheduled'),
(2, 2, '2026-12-11 11:30:00', 'Completed');


-- Displaying all department records

SELECT * FROM department;


-- Displaying all doctor records

SELECT * FROM doctor;


-- Displaying all patient records

SELECT * FROM patient;


-- Displaying all appointment records

SELECT * FROM appointment;


-- =====================================================
-- CONSTRAINT TESTING
-- =====================================================


-- 1. CHECKING FOREIGN KEY CONSTRAINT

INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES ('REG103', 'Vijay Kumar', 'Neurologist', 'vijay@citycare.com', 99);

-- Error: Foreign Key Constraint Error.


-- 2. CHECKING CHECK CONSTRAINT

INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Kiran Raj', '2001-04-15', '9876543212', 'C+');

-- Error: CHECK Constraint Error.


-- 3. CHECKING UNIQUE CONSTRAINT

INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Ajay Kumar', '2002-03-10', '9876543213', 'B+'),
('Neha Roy', '2001-06-20', '9876543213', 'A-');

-- Error: Duplicate Entry for phone_number.


-- 4. CHECKING NOT NULL CONSTRAINT

INSERT INTO doctor (registration_number, specialization, email, department_id)
VALUES ('REG104', 'Dermatologist', 'doctor104@citycare.com', 1);

-- Error: NOT NULL Constraint Error.