CityCare Hospital – Database Design and Implementation

Task Description

Designed and implemented a relational database named "citycare_db" using MySQL to manage the basic operations of CityCare Hospital.

Work Completed

1. Created the "citycare_db" database.
2. Identified and created four tables:
   - department
   - doctor
   - patient
   - appointment
3. Defined columns, data types and constraints for all tables.
4. Implemented Primary Keys and AUTO_INCREMENT.
5. Implemented NOT NULL, UNIQUE, FOREIGN KEY, CHECK and DEFAULT constraints.
6. Inserted two sample records into each table.
7. Verified table structures using "SHOW TABLES" and "DESCRIBE".
8. Displayed inserted records using SELECT queries.
9. Tested database constraints using invalid INSERT statements.

Constraint Testing and Expected Errors

Test| Expected error| Reason
Foreign Key| Foreign Key Constraint Error| Department ID 99 does not exist.
CHECK| CHECK Constraint Error| Blood group C+ is invalid.
UNIQUE| Duplicate Entry Error| Two patients have the same phone number.
NOT NULL| NOT NULL Constraint Error| Doctor name was not provided.

Conclusion-Successfully designed and implemented the CityCare Hospital relational database using MySQL. Verified the tables, inserted sample records and tested the required database constraints.
