# Student Records Database Management System (DBMS)

## Description
This project implements a fully-featured **Student Records Database** using MySQL.  
It includes tables, relationships, and constraints designed to manage student, course, enrollment, and instructor data.  
The project demonstrates best practices in database design, including primary keys (PK), foreign keys (FK), NOT NULL, UNIQUE constraints, and many-to-many (M-M) and one-to-many (1-M) relationships.

## Project Structure
- `student_records.sql` – Contains all `CREATE TABLE` statements for the database.
- ERD (Entity-Relationship Diagram) – Optional screenshot or link illustrating the database structure.

## Tables Included
1. **Students** – Student details (ID, name, DOB, email)  
2. **Courses** – Course details (ID, name, credits)  
3. **Enrollments** – Many-to-many relationship between Students and Courses, with grade and enrollment date  
4. **Instructors** – Instructor details (ID, name, email)  
5. **CourseAssignments** – One-to-many relationship: each course assigned to an instructor  

## How to Run / Setup
1. Install **MySQL** or use **MySQL Workbench** / **phpMyAdmin**.  
2. Open your SQL editor.  
3. Import or run the `student_records.sql` file:  
   ```sql
   SOURCE path/to/student_records.sql;
