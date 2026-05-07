create database ss12;
use ss12;

create table Department(
	DeptID varchar(5) primary key,
	DeptName varchar(50)
);

create table Student(
	StudentID varchar(6) primary key,
    FullName varchar(50),
    Gender varchar(10),
    BirthDate date,
    DeptID varchar(5),
    foreign key (DeptID) references Department(DeptID)
);

create table Course(
	CourseID varchar(6) primary key,
    CourseName varchar(50),
    Credits int
);

create table Enrollment(
	StudentID varchar(6),
    foreign key (StudentID) references Student(StudentID),
    CourseID varchar(6),
    foreign key (CourseID) references Course(CourseID),
    Score decimal(4,2)
);

INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

-- 1
create view ViewStudentBasic as
select StudentID,FullName,DeptName
from Student s
inner join Department d on s.DeptID= d.DeptID
with check option;

select * from ViewStudentBasic;
-- 2
create index idxFullName
on Student(FullName);
-- 3 
 DELIMITER $$
 
 create procedure GetStudentsIT()
 begin
	select StudentID,FullName,Gender,BirthDate,DeptName
    from Student s
    inner join Department d on s.DeptID= d.DeptID
    where d.DeptName = "Information Technology";
 end $$
 
 call GetStudentsIT()
DELIMITER ;
 -- 4
 create view ViewStudentCountByDept as
 select d.DeptName,count(s.StudentID) as TotalStudents
 from Department d
 left join Student s on d.DeptID = s.DeptID
 group by d.DeptName;
 
 select * from ViewStudentCountByDept;
 
 