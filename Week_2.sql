CREATE DATABASE college_db;
USE college_db;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Information Technology'),
(3,'Electronics'),
(4,'Mechanical'),
(5,'Civil');
select *from Departments;
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male','Female','Other'),
    dob DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
INSERT INTO Students VALUES
(1,'Amit','amit@gmail.com','Male','2002-01-10',1),
(2,'Neha','neha@gmail.com','Female','2001-05-15',2),
(3,'Ravi','ravi@gmail.com','Male','2002-08-20',1),
(4,'Pooja','pooja@gmail.com','Female','2001-03-12',3),
(5,'Karan','karan@gmail.com','Male','2002-11-05',4),
(6,'Sneha','sneha@gmail.com','Female','2002-07-22',1),
(7,'Arjun','arjun@gmail.com','Male','2001-09-09',2),
(8,'Meena','meena@gmail.com','Female','2002-02-14',5),
(9,'Rahul','rahul@gmail.com','Male','2001-12-30',3),
(10,'Anita','anita@gmail.com','Female','2002-06-18',1);
select *from Students;
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    credits INT CHECK (credits > 0),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
INSERT INTO Courses VALUES
(101,'DBMS',1,4),
(102,'Operating Systems',1,4),
(103,'Data Structures',1,3),
(104,'Networking',2,3),
(105,'Digital Electronics',3,4),
(106,'Thermodynamics',4,4),
(107,'Surveying',5,3),
(108,'Web Development',2,4);
select *from Courses;
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Enrollments VALUES
(1,1,101,'2024-01-10'),
(2,1,102,'2024-01-12'),
(3,2,104,'2024-01-11'),
(4,3,101,'2024-01-10'),
(5,3,103,'2024-01-13'),
(6,4,105,'2024-01-15'),
(7,5,106,'2024-01-16'),
(8,6,101,'2024-01-10'),
(9,6,103,'2024-01-14'),
(10,7,104,'2024-01-11'),
(11,8,107,'2024-01-17'),
(12,9,105,'2024-01-15'),
(13,10,101,'2024-01-10'),
(14,10,102,'2024-01-12'),
(15,10,103,'2024-01-14');
select *from Enrollments;
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT CHECK (marks_obtained BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Marks VALUES
(1,1,101,85),
(2,1,102,78),
(3,2,104,65),
(4,3,101,90),
(5,3,103,88),
(6,4,105,72),
(7,5,106,60),
(8,6,101,95),
(9,6,103,82),
(10,7,104,70),
(11,8,107,68),
(12,9,105,75),
(13,10,101,92),
(14,10,102,80),
(15,10,103,85);
select *from Marks;
SELECT * FROM Students;
SELECT * FROM Students WHERE department_id = 1;
SELECT c.course_name, d.department_name
FROM Courses c
JOIN Departments d ON c.department_id = d.department_id;
SELECT student_id
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id) > 1;
SELECT DISTINCT s.name
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks_obtained > 75;
SELECT s.name, c.course_name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id;
SELECT s.name
FROM Students s
LEFT JOIN Marks m ON s.student_id = m.student_id
WHERE m.mark_id IS NULL;
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_name;
SELECT c.course_name, AVG(m.marks_obtained) AS avg_marks
FROM Courses c
JOIN Marks m ON c.course_id = m.course_id
GROUP BY c.course_name;