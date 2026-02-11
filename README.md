# University Management System - SQL Checkpoint

## Project Overview

This project involves designing and implementing a normalized relational database for a university system. It covers schema design (3NF), table creation with constraints, data insertion, and complex SQL queries.

## Database Schema

The system consists of four main entities:

- **Instructors**: Faculty members belonging to specific departments.
- **Students**: Enrolled learners with age and email constraints.
- **Courses**: Academic classes linked to specific instructors.
- **Enrollments**: A linking table managing the many-to-many relationship between Students and Courses.

## Key Features

- **Normalization**: Applied up to 3NF to reduce data redundancy.
- **Data Integrity**: Used `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, and `CHECK` constraints.
- **Automation**: Implemented `ON DELETE CASCADE` to maintain referential integrity during record deletion.

## How to Run

1. Copy the contents of `solution.sql`.
2. Paste into any SQL editor (MySQL or PostgreSQL).
3. Execute to see the table creation, data insertion, and query results.
