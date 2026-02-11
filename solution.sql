-- STEP 1 & 2: CREATE TABLES
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age > 17)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    grade CHAR(1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

-- STEP 3: INSERT DATA
INSERT INTO Instructors VALUES (1, 'Dr. Ebun', 'Computer Science'), (2, 'Prof. Alice', 'Mathematics'), (3, 'Dr. Smith', 'Physics');
INSERT INTO Students VALUES (101, 'John Doe', 'john@example.com', 20), (102, 'Jane Smith', 'jane@example.com', 22), (103, 'Alex Brown', 'alex@example.com', 19);
INSERT INTO Courses VALUES (501, 'Database Systems', 3, 1), (502, 'Calculus', 4, 2), (503, 'Quantum Mechanics', 3, 3);
INSERT INTO Enrollments VALUES (101, 501, 'A'), (101, 502, 'B'), (102, 501, 'A'), (103, 503, 'B');

-- STEP 4: QUERIES
-- 1. Students in Database Systems
SELECT s.name 
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.title = 'Database Systems';

-- 2. List courses and instructors
SELECT c.title, i.name 
FROM Courses c
JOIN Instructors i ON c.instructor_id = i.instructor_id;

-- 3. Students not enrolled in any course
SELECT name FROM Students 
WHERE student_id NOT IN (SELECT student_id FROM Enrollments);

-- 4. Update email
UPDATE Students SET email = 'new_jane@example.com' WHERE student_id = 102;

-- 5. Delete course
DELETE FROM Courses WHERE course_id = 503;

-- Final check: show all remaining courses
SELECT * FROM Courses;