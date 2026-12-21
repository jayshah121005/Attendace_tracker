
create database Student_Tracker1;
use Student_Tracker1;

-- create tables

-- department table
create table Dept(
Dept_id varchar(10) primary key,
Dept_name varchar(50)
);

-- student table
create table Student(
Student_id varchar(10) primary key,
student_Name varchar(50),
dob date,
gender varchar(10),
email varchar(100),
phone_number varchar(15),
address varchar(100),
admission_date date,
Dept_id varchar(10),
foreign key(Dept_id) references Dept(Dept_id)
);

-- faculty table
create table Faculty(
Faculty_id varchar(10) primary key,
fac_name varchar(50),
email varchar(100),
phone_no varchar(15),
experience_years int,
Dept_id varchar(10),
foreign key(Dept_id) references Dept(Dept_id)
);

-- courses table
create table Courses(
Course_id varchar(10) primary key,
Course_name varchar(50),
Faculty_id varchar(10),
foreign key(Faculty_id) references Faculty(Faculty_id)
);

-- enrollment table
create table Enrollments(
Enrollment_id varchar(10) primary key,
student_id varchar(10),
course_id varchar(10),
enrollment_date date,
foreign key(student_id) references Student(Student_id),
foreign key(course_id) references Courses(Course_id),
unique(student_id,course_id)
);

-- attendance table
create table Attendance(
Attendance_id varchar(10) primary key,
student_id varchar(10),
course_id varchar(10),
Attendance_date date,
Attendance_status enum('Present','Absent','Late'),
foreign key(student_id) references Student(Student_id),
foreign key(course_id) references Courses(Course_id),
unique(student_id,course_id,Attendance_date)
);

-- grades table
create table Grade(
Grade_id varchar(10) primary key,
student_id varchar(10),
course_id varchar(10),
marks_obtained int,
grade varchar(10),
foreign key(student_id) references Student(Student_id),
foreign key(course_id) references Courses(Course_id)
);


-- insert data into department

insert into Dept values
('D01','Computer Science'),
('D02','Information Technology'),
('D03','Mechanical'),
('D04','Civil'),
('D05','Electronics');


-- insert data into student

insert into Student values
('S001','Rahul Shah','2003-04-12','Male','rahul@gmail.com','9876543210','Surat','2023-06-15','D01'),
('S002','Priya Patel','2002-08-21','Female','priya@gmail.com','9876543211','Ahmedabad','2023-06-15','D02'),
('S003','Amit Mehta','2003-01-15','Male','amit@gmail.com','9876543212','Vadodara','2023-06-16','D01'),
('S004','Neha Desai','2002-11-05','Female','neha@gmail.com','9876543213','Surat','2023-06-16','D03'),
('S005','Karan Joshi','2003-06-18','Male','karan@gmail.com','9876543214','Rajkot','2023-06-17','D02'),
('S006','Riya Shah','2002-03-25','Female','riya@gmail.com','9876543215','Surat','2023-06-17','D04'),
('S007','Arjun Patel','2003-09-10','Male','arjun@gmail.com','9876543216','Ahmedabad','2023-06-18','D01'),
('S008','Sneha Mehta','2002-12-30','Female','sneha@gmail.com','9876543217','Valsad','2023-06-18','D05'),
('S009','Dev Modi','2003-07-07','Male','dev@gmail.com','9876543218','Bharuch','2023-06-19','D03'),
('S010','Anjali Shah','2002-05-14','Female','anjali@gmail.com','9876543219','Surat','2023-06-19','D02');


-- insert data into faculty

insert into Faculty values
('F001','Amit Sharma','amit.f@gmail.com','9876500010',6,'D01'),
('F002','Neha Patel','neha.f@gmail.com','9876500011',8,'D02'),
('F003','Raj Mehta','raj.f@gmail.com','9876500012',4,'D03'),
('F004','Priya Shah','priya.f@gmail.com','9876500013',7,'D04'),
('F005','Karan Desai','karan.f@gmail.com','9876500014',3,'D05');


-- insert data into courses

insert into Courses values
('C001','Python Programming','F001'),
('C002','Database Management','F002'),
('C003','Machine Learning','F001'),
('C004','Engineering Mechanics','F003'),
('C005','Civil Engineering','F004'),
('C006','Digital Electronics','F005'),
('C007','Web Development','F002');


-- insert data into enrollments

insert into Enrollments values
('E001','S001','C001','2023-07-01'),
('E002','S001','C003','2023-07-01'),
('E003','S002','C002','2023-07-02'),
('E004','S002','C007','2023-07-02'),
('E005','S003','C001','2023-07-03'),
('E006','S003','C003','2023-07-03'),
('E007','S004','C004','2023-07-04'),
('E008','S005','C002','2023-07-04'),
('E009','S005','C007','2023-07-05'),
('E010','S006','C005','2023-07-05'),
('E011','S007','C001','2023-07-06'),
('E012','S008','C006','2023-07-06'),
('E013','S009','C004','2023-07-07'),
('E014','S010','C002','2023-07-07');


-- insert data into attendance

insert into Attendance values
('A001','S001','C001','2023-08-01','Present'),
('A002','S001','C001','2023-08-02','Absent'),
('A003','S001','C001','2023-08-03','Present'),
('A004','S001','C003','2023-08-01','Present'),
('A005','S002','C002','2023-08-01','Present'),
('A006','S002','C002','2023-08-02','Late'),
('A007','S002','C002','2023-08-03','Absent'),
('A008','S003','C001','2023-08-01','Present'),
('A009','S003','C001','2023-08-02','Present'),
('A010','S003','C003','2023-08-01','Absent'),
('A011','S004','C004','2023-08-01','Present'),
('A012','S004','C004','2023-08-02','Late'),
('A013','S005','C002','2023-08-01','Absent'),
('A014','S005','C007','2023-08-01','Present'),
('A015','S006','C005','2023-08-01','Present'),
('A016','S007','C001','2023-08-01','Absent'),
('A017','S008','C006','2023-08-01','Present'),
('A018','S009','C004','2023-08-01','Late'),
('A019','S010','C002','2023-08-01','Present'),
('A020','S010','C002','2023-08-02','Present');


-- insert data into grades

insert into Grade values
('G001','S001','C001',92,'A'),
('G002','S001','C003',85,'B'),
('G003','S002','C002',78,'B'),
('G004','S002','C007',95,'A'),
('G005','S003','C001',88,'B'),
('G006','S003','C003',91,'A'),
('G007','S004','C004',65,'C'),
('G008','S005','C002',72,'C'),
('G009','S005','C007',89,'B'),
('G010','S006','C005',55,'D'),
('G011','S007','C001',96,'A'),
('G012','S008','C006',81,'B'),
('G013','S009','C004',45,'F'),
('G014','S010','C002',87,'B');


-- =====================================================
-- 1. CRUD OPERATIONS
-- =====================================================

-- insert

insert into Student values
('S011','Vishal Patel','2003-05-12','Male','vishal@gmail.com','9876543220','Surat','2023-06-20','D01');

-- update

update Student
set address = 'Ahmedabad'
where Student_id = 'S011';

-- delete

delete from Student
where Student_id = 'S011';

-- select

select * from Student;
select * from Faculty;
select * from Courses;
select * from Enrollments;


-- =====================================================
-- 2. WHERE, HAVING AND LIMIT
-- =====================================================

-- students from computer science department

select *
from Student
where Dept_id = 'D01';

-- top 10 highest marks

select *
from Grade
order by marks_obtained desc
limit 10;

-- students having attendance below 75%

select student_id,
count(*) as total_classes,
sum(case when Attendance_status = 'Present' then 1 else 0 end) as present_classes,
round(sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*),2) as attendance_percentage
from Attendance
group by student_id
having attendance_percentage < 75;


-- =====================================================
-- 3. AND, OR, NOT OPERATORS
-- =====================================================

-- students below 50% attendance and failing marks

select s.Student_id,s.student_Name,g.marks_obtained
from Student s
join Grade g
on s.Student_id = g.student_id
where g.marks_obtained < 50
and s.Student_id in(
    select student_id
    from Attendance
    group by student_id
    having sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*) < 50
);

-- students scoring above 90 or having perfect attendance

select *
from Student s
where exists(
    select *
    from Grade g
    where g.student_id = s.Student_id
    and g.marks_obtained > 90
)
or (
    exists(
        select *
        from Attendance a
        where a.student_id = s.Student_id
    )
    and not exists(
        select *
        from Attendance a
        where a.student_id = s.Student_id
        and a.Attendance_status <> 'Present'
    )
);

-- faculty not assigned to any course

select *
from Faculty
where Faculty_id not in(
    select Faculty_id
    from Courses
    where Faculty_id is not null
);


-- =====================================================
-- 4. ORDER BY AND GROUP BY
-- =====================================================

-- list students alphabetically

select *
from Student
order by student_Name asc;

-- count students in each department

select Dept_id,count(*) as total_students
from Student
group by Dept_id;

-- average marks in each course

select course_id,avg(marks_obtained) as average_marks
from Grade
group by course_id;


-- =====================================================
-- 5. AGGREGATE FUNCTIONS
-- =====================================================

-- average attendance percentage

select student_id,
round(sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*),2) as attendance_percentage
from Attendance
group by student_id;

-- highest marks in each course

select course_id,max(marks_obtained) as highest_marks
from Grade
group by course_id;

-- lowest marks in each course

select course_id,min(marks_obtained) as lowest_marks
from Grade
group by course_id;

-- total students in each department

select Dept_id,count(*) as total_students
from Student
group by Dept_id;

-- total marks in each course

select course_id,sum(marks_obtained) as total_marks
from Grade
group by course_id;


-- =====================================================
-- 6. PRIMARY KEY AND FOREIGN KEY
-- =====================================================

-- check student and department relationship

select *
from Student s
join Dept d
on s.Dept_id = d.Dept_id;

-- check faculty and courses relationship

select f.Faculty_id,f.fac_name,c.Course_name
from Faculty f
join Courses c
on f.Faculty_id = c.Faculty_id;


-- =====================================================
-- 7. JOINS
-- =====================================================

-- inner join

select s.Student_id,s.student_Name,d.Dept_name
from Student s
inner join Dept d
on s.Dept_id = d.Dept_id;

-- left join: students without enrollment

select s.Student_id,s.student_Name
from Student s
left join Enrollments e
on s.Student_id = e.student_id
where e.Enrollment_id is null;

-- right join: courses without faculty

select c.Course_id,c.Course_name,f.fac_name
from Faculty f
right join Courses c
on f.Faculty_id = c.Faculty_id
where f.Faculty_id is null;

-- full outer join alternative in mysql

select s.Student_id,s.student_Name,g.course_id,g.marks_obtained
from Student s
left join Grade g
on s.Student_id = g.student_id

union

select s.Student_id,s.student_Name,g.course_id,g.marks_obtained
from Student s
right join Grade g
on s.Student_id = g.student_id
where s.Student_id is null;


-- =====================================================
-- 8. SUBQUERIES
-- =====================================================

-- students scoring above average marks

select *
from Student
where Student_id in(
    select student_id
    from Grade
    where marks_obtained > (
        select avg(marks_obtained)
        from Grade
    )
);

-- courses taught by faculty having 5+ years experience

select *
from Courses
where Faculty_id in(
    select Faculty_id
    from Faculty
    where experience_years >= 5
);

-- students who missed more than 10 classes

select *
from Student
where Student_id in(
    select student_id
    from Attendance
    where Attendance_status = 'Absent'
    group by student_id
    having count(*) > 10
);


-- =====================================================
-- 9. DATE AND TIME FUNCTIONS
-- =====================================================

-- extract month from attendance date

select Attendance_id,month(Attendance_date) as attendance_month
from Attendance;

-- calculate years since admission

select Student_id,student_Name,
timestampdiff(year,admission_date,curdate()) as years_since_admission
from Student;

-- format date as DD-MM-YYYY

select Attendance_id,
date_format(Attendance_date,'%d-%m-%Y') as formatted_date
from Attendance;


-- =====================================================
-- 10. STRING FUNCTIONS
-- =====================================================

-- convert faculty names into uppercase

select upper(fac_name) as faculty_name
from Faculty;

-- remove extra spaces

select trim(student_Name) as student_name
from Student;

-- replace null email

select Student_id,
coalesce(email,'Email Not Provided') as email
from Student;


-- =====================================================
-- 11. WINDOW FUNCTIONS
-- =====================================================

-- rank students based on total marks

select student_id,
sum(marks_obtained) as total_marks,
rank() over(order by sum(marks_obtained) desc) as student_rank
from Grade
group by student_id;

-- cumulative attendance percentage per student and course

select student_id,course_id,Attendance_date,
round(
    sum(case when Attendance_status = 'Present' then 1 else 0 end)
    over(partition by student_id,course_id order by Attendance_date,Attendance_id)
    * 100.0 /
    count(*) over(partition by student_id,course_id order by Attendance_date,Attendance_id)
,2) as cumulative_attendance
from Attendance;

-- running total of students enrolled per month

select enrollment_month,monthly_students,
sum(monthly_students) over(order by enrollment_month) as running_total
from(
    select date_format(enrollment_date,'%Y-%m') as enrollment_month,
    count(*) as monthly_students
    from Enrollments
    group by date_format(enrollment_date,'%Y-%m')
) as monthly_data;


-- =====================================================
-- 12. CASE EXPRESSIONS
-- =====================================================

-- student performance levels

select student_id,marks_obtained,
case
    when marks_obtained > 90 then 'Excellent'
    when marks_obtained between 75 and 90 then 'Good'
    else 'Needs Improvement'
end as performance_level
from Grade;

-- attendance categories

select student_id,
round(sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*),2) as attendance_percentage,
case
    when sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*) > 80
    then 'Regular'
    when sum(case when Attendance_status = 'Present' then 1 else 0 end)*100/count(*) between 50 and 80
    then 'Irregular'
    else 'Defaulter'
end as attendance_category
from Attendance
group by student_id;


-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

select count(*) as total_departments from Dept;
select count(*) as total_students from Student;
select count(*) as total_faculty from Faculty;
select count(*) as total_courses from Courses;
select count(*) as total_enrollments from Enrollments;
select count(*) as total_attendance from Attendance;
select count(*) as total_grades from Grade;

-- student and department details

select s.Student_id,s.student_Name,d.Dept_name
from Student s
join Dept d
on s.Dept_id = d.Dept_id;

-- student marks and course details

select s.student_Name,c.Course_name,g.marks_obtained,g.grade
from Student s
join Grade g
on s.Student_id = g.student_id
join Courses c
on g.course_id = c.Course_id;

-- student attendance details

select s.student_Name,c.Course_name,a.Attendance_date,a.Attendance_status
from Student s
join Attendance a
on s.Student_id = a.student_id
join Courses c
on a.course_id = c.Course_id;

-- project completed
