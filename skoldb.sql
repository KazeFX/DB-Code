SELECT * FROM Course;


SELECT * FROM Teacher;


SELECT Name, Credits FROM Course;


SELECT c.Name, c.Credits, t.Name FROM Course c
JOIN Teacher t on c.TeacherId = t.Id;


SELECT s.Name, e.Grade FROM Student s
JOIN Enrollment e on s.Id = e.StudentId
JOIN Course c on e.CourseId = c.Id
WHERE c.Name = 'Databaser';


# Hämta
SELECT c.Name, t.Name, c.Credits FROM Course c
JOIN Teacher t on c.TeacherId = t.Id
WHERE t.Name = 'Gustav';


SELECT s.Name, c.Name, e.Grade FROM Student s
JOIN Enrollment e ON s.Id = e.StudentId
JOIN Course c ON c.Id = e.CourseId
WHERE s.Name = 'Anna Andersson';


SELECT COUNT(s.Name) AntalStudenterMedVG FROM Student s
JOIN Enrollment e ON s.Id = e.StudentId
JOIN Course c ON c.Id = e.CourseId
WHERE c.Name = 'Databaser' AND e.Grade = 2;


SELECT AVG(Enrollment.Grade) FROM Enrollment;


SELECT c.Name, AVG(e.Grade) FROM Enrollment e
JOIN Course c on e.CourseId = c.Id
WHERE c.Name = 'Databaser';


SELECT c.Name, ROUND(AVG(e.Grade),2) as Medelsnittsbetyg FROM Enrollment e
JOIN Course c on e.CourseId = c.Id
GROUP BY c.Name
ORDER BY c.Name;

SELECT s.Name, count(e.Grade) as AntalBetyg FROM Student s
JOIN Enrollment e on s.Id = e.StudentId
JOIN Course c on e.CourseId = c.Id
GROUP BY s.Name
HAVING AntalBetyg >= 4
ORDER BY s.Name;

SELECT s.Name, AVG(e.Grade) FROM Student s
JOIN Enrollment e on s.Id = e.StudentId
JOIN Course c on e.CourseId = c.Id
WHERE s.Id = 5;

ALTER TABLE Student
    modify Name VARCHAR(128) not null,
    add unique (Email);

ALTER TABLE Teacher
    modify Name varchar(128) not null,
    add unique (Email);

show create table Student;

CREATE TABLE `Student` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(128) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DateOfBirth` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

delimiter //

drop procedure SelectAllStudents;
create procedure SelectAllStudents()
    begin
        select * from Student;
    end //

drop procedure SelectStudentCourseInfo;
create procedure SelectStudentCourseInfo(IN inStudentId int)
    begin
        select s.Name, e.Grade, c.Name from Student s
        join Enrollment e on s.Id = e.StudentId
        join Course c on e.CourseId = c.Id
        where s.Id = inStudentId;
    end //

drop procedure InsertStudent;
create procedure InsertStudent(IN inName varchar(100), IN inEmail varchar(100), inDateOfBirth date, out outInsertId int)
    begin
        insert into Student(Name, Email, DateOfBirth)
            values (inName, inEmail, inDateOfBirth);
        set outInsertId = last_insert_id();
    end //


call SelectAllStudents();
call SelectStudentCourseInfo(1);
call InsertStudent('Da1212rth', 'rebe1221lscum@mail.com', CURRENT_DATE, @outId);

Create table GradeLog(
    StudentId int,
    CourseId int,
    OldGrade int,
    NewGrade int,
    ChangedAt datetime);

SHOW VARIABLES LIKE 'log_bin_trust_function_creators';

create trigger LogGradeChange
after update on Enrollment
for each row
    insert into GradeLog(StudentId, CourseId, OldGrade, NewGrade, ChangedAt)
    values (OLD.StudentId, OLD.CourseId, OLD.Grade, NEW.Grade, NOW());

update Enrollment set Grade = 2 where StudentId = 6 and CourseId = 5;


start transaction ;

delete from Enrollment where StudentId = 6 and CourseId = 3;

insert into Enrollment (StudentId, CourseId, EnrollmentDate)
values (6, 99, now());

rollback ;