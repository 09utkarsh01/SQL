CREATE DATABASE UNIVERSITY;
USE UNIVERSITY;
CREATE TABLE Students(
StudentID INT PRIMARY KEY,
StudentsName VARCHAR(100) NOT NULL,
Department VARCHAR(50) NOT NULL
);
CREATE TABLE Courses(
CourseID INT PRIMARY KEY,
CourseNmae VARCHAR(100)NOT NULL,
Credits INT NOT NULL
);
CREATE TABLE  Enrollments (
EnrollmentID INT PRIMARY KEY,
StudentID INT NOT NULL,
CourseID INT NOT NULL,
EnrollmentDate DATE NOT NULL,
CONSTRAINT FK_Enrollments_students
   FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
   CONSTRAINT FK_Enrollments_Courses
   FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
INSERT INTO STUDENTS 
VALUES
 (1,'Amit', 'Computer Science'),
  (2,'Neha', 'Mechanical'),
   (3,'Rahul', 'Electrical'),
    (4,'Priya', 'Computer Science');
    
INSERT INTO Courses 
VALUES
(101,'SQL Fundamentals',4),
 (102,'Data Structures',3), 
 (103,'Thermodynamics',4);
 
 INSERT INTO Enrollments 
 VALUES
 (1, 1, 101, '2024-01-10'),
 (2, 1, 102, '2024-01-12'),
 (3, 2, 103, '2024-01-15');
 
 SELECT* FROM STUDENTS;
 SELECT* FROM COURSES;
 SELECT* FROM ENRO LLMENTS;
 
--  FIND TOTAL COURSES ENROLLED     ?????????????????????????????-----------------------------------
SELECT
s.StudentID,
s.StudentSName,
COUNT(e.CourseID) AS TotalCoursesEnrolled
FROM Students as s
LEFT JOIN EnrollmentS as e
ON s.studentID= e.studentID
GROUP BY 
s.StudentID, 
s.StudentSName; 

 -- Students enrolled in more that 1 course?--------------------------------------------------------------------------- 
 SELECT 
 S.studentID,s.StudentsName,
 COUNT(e.CourseID)as TotalCourses
 FROM
 Students as s
 INNER JOIN
 Enrollments as e 
 ON S.studentID= e.studentID 
 GROUP BY 
 s.StudentID,
 s.StudentsName 
 HAVING COUNT(e.courseID) > 1;
 
 -- students with zero enrollments?--------------------------------------------------------------------------------------
 Select 
 s.StudentID,
 s.studentsName
 FROM Students as S
 LEFT JOIN Enrollments e
 ON s.studentID = e.studentID
 GROUP BY 
 s.StudentID,
 s.StudentsName
 HAVING COUNT(e.CourseId)=0;
 
 -- Department - wise total enrollments?--  -------------------------------------------------------------------------------------- 
 SELECT
 s.Department,
 COUNT(e.courseID) AS TotalEnrollments
 FROM Students as s
 LEFT JOIN enrollments as e 
 ON s.StudentID = e.studentid
 GROUP BY S.department;