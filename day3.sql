create database Collegedb;
use Collegedb;
CREATE TABLE Students1 (
    student_id VARCHAR(50),
    name VARCHAR(50),
    marks INT,
    city VARCHAR(20)
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);
CREATE TABLE Enrollments (
    enrolled_id INT PRIMARY KEY,
    student_id VARCHAR(50),
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES Students1(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
CREATE TABLE CourseAssignments (
    assign_id INT PRIMARY KEY,
    course_id INT,
    teacher_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);
INSERT INTO Students VALUES
(1, 'Amit', 95, 'A', 'Delhi'),
(2, 'Riya', 88, 'B', 'Mumbai'),
(3, 'Sohan', 45, 'C', 'Delhi'),
(4, 'Neha', 76, 'B', 'Chennai'),
(5, 'Raj', 30, 'F', 'Delhi'),
(6, 'Simran', 92, 'A', 'Mumbai');
insert into Courses values(101, 'Database Systems', 4), (102, 'Operating Systems', 3), (103, 'Data Structures', 4), (104, 'Computer Networks', 3);
insert into Teachers values(201, 'Dr. Sharma', 'Computer Science'), (202, 'Dr. Mehta', 'Information Technology'), (203, 'Prof. Verma', 'Electronics');