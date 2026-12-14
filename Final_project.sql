create table departments (
    departmentid int primary key,
    departmentname varchar(100)
);

create table students (
    studentid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    birthdate date,
    enrollmentdate date
);

create table courses (
    courseid int primary key,
    coursename varchar(100),
    departmentid int,
    credits int,
    foreign key (departmentid) references departments(departmentid)
);

create table instructors (
    instructorid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    departmentid int,
    salary decimal(10,2),
    foreign key (departmentid) references departments(departmentid)
);

create table enrollments (
    enrollmentid int primary key,
    studentid int,
    courseid int,
    enrollmentdate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);

depart ment
==============================================

insert into departments (departmentid, departmentname)
values (1, 'Computer Science'),
       (2, 'Mathematics');

studentid
=========================
insert into students (studentid, firstname, lastname, email, birthdate, enrollmentdate)
values (1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
       (2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');
	   
course
=========================================
insert into courses (courseid, coursename, departmentid, credits)
values (101, 'Introduction to SQL', 1, 3),
       (102, 'Data Structures', 2, 4);
	   
instructer
======================
insert into instructors (instructorid, firstname, lastname, email, departmentid)
values (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
       (2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);

enrollme
=====================
insert into enrollments (enrollmentid, studentid, courseid, enrollmentdate)
values (1, 1, 101, '2022-08-01'),
       (2, 2, 102, '2021-08-01');

	   




========================================================================
q1.
==

insert into departments values (3, 'physics');
insert into students values (3, 'amit', 'patel', 'amit@email.com', '2001-03-10', '2023-08-01');
insert into courses values (103, 'calculus', 2, 4);
insert into instructors values (3, 'raj', 'mehta', 'raj@univ.com', 1, 75000);
insert into enrollments values (3, 3, 103, '2023-08-01');

select * from students;
select * from courses;
select * from instructors;
select * from enrollments;
select * from departments;

update students set email = 'john.new@email.com' where studentid = 1;
update courses set credits = 4 where courseid = 101;
update instructors set salary = 80000 where instructorid = 1;
update enrollments set enrollmentdate = '2022-08-15' where enrollmentid = 1;
update departments set departmentname = 'cs & it' where departmentid = 1;

delete from enrollments where enrollmentid = 3;
delete from students where studentid = 3;
delete from courses where courseid = 103;
delete from instructors where instructorid = 3;
delete from departments where departmentid = 3;


q2.
==
select * from students where year(enrollmentdate) > 2022;

q3.
==
select c.* from courses c join departments d on c.departmentid = d.departmentid where d.departmentname = 'mathematics' limit 5;

q4.
==
select courseid, count(studentid) as totalstudents from enrollments group by courseid having count(studentid) > 5;

q5.
==
select s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
where e.courseid in (
    select courseid
    from courses
    where coursename in ('Introduction to SQL', 'Data Structures')
)
group by s.studentid, s.firstname, s.lastname
having count(distinct e.courseid) = 2;

q6.
==
select distinct s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
where e.courseid in (
    select courseid
    from courses
    where coursename in ('Introduction to SQL', 'Data Structures')
);

q7.
==
select avg(credits) as average_credits from courses;

q8.
==
select max(i.salary) as max_salary
from instructors i
join departments d on i.departmentid = d.departmentid
where d.departmentname = 'Computer Science';


q9.
==
select d.departmentid, d.departmentname, count(distinct e.studentid) as total_students
from departments d
left join courses c on d.departmentid = c.departmentid,
enrollments e
where c.courseid = e.courseid
group by d.departmentid, d.departmentname;

q10.
==
select s.studentid, s.firstname, s.lastname, c.courseid, c.coursename
from students s
inner join enrollments e on s.studentid = e.studentid,
courses c
where e.courseid = c.courseid;

q11.
==
select s.studentid, s.firstname, s.lastname,
       (select c.coursename from courses c where c.courseid = e.courseid) as coursename
from students s
left join enrollments e on s.studentid = e.studentid;

q12.
==
select distinct s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
where e.courseid in (
    select courseid
    from enrollments
    group by courseid
    having count(studentid) > 10
);

q13.
==
select studentid, firstname, lastname, year(enrollmentdate) as enrollment_year
from students;

q14.
==
select instructorid, concat(firstname, ' ', lastname) as full_name
from instructors;

q15.
==
select courseid,
       enrollmentdate,
       count(studentid) as enrolled_count,
       sum(count(studentid)) over (
           partition by courseid
           order by enrollmentdate, enrollmentid
       ) as running_total
from enrollments
group by courseid, enrollmentdate, enrollmentid;

q16.
==
select studentid,
       firstname,
       lastname,
       enrollmentdate,
       case
           when timestampdiff(year, enrollmentdate, curdate()) > 4 then 'Senior'
           else 'Junior'
       end as student_status
from students;