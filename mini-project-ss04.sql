create database mini_project_ss04;
use mini_project_ss04;

create table student (
    student_id int primary key auto_increment,
    full_name varchar(100) not null,
    birth_date date,
    email varchar(100) unique not null
);

create table teacher (
    teacher_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) unique not null
);

create table course (
    course_id int primary key auto_increment,
    course_name varchar(100) not null,
    course_description varchar(255),
    total_sessions int check (total_sessions > 0)
);

create table teacher_course (
    teacher_id int,
    course_id int,

    primary key (teacher_id, course_id),
    foreign key (teacher_id) references teacher(teacher_id),
    foreign key (course_id) references course(course_id)
);

create table enrollment (
    enroll_id int primary key auto_increment,
    student_id int,
    course_id int,
    enroll_date date not null,

    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    unique(student_id, course_id)
);

create table score (
    score_id int primary key auto_increment,
    student_id int,
    course_id int,
    mid_score decimal(3,1) check (mid_score between 0 and 10),
    final_score decimal(3,1) check (final_score between 0 and 10),

    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    unique(student_id, course_id)
);

insert into student(full_name, birth_date, email)
values
('Nguyễn Văn A', '2002-05-10', 'a@gmail.com'),
('Trần Thị B', '2001-08-15', 'b@gmail.com'),
('Lê Văn C', '2003-01-20', 'c@gmail.com'),
('Phạm Thị D', '2002-12-01', 'd@gmail.com'),
('Hoàng Văn E', '2001-03-25', 'e@gmail.com');

insert into course(course_name, course_description, total_sessions)
values
('Cơ sở dữ liệu', 'Học về SQL và CSDL', 15),
('Lập trình Java', 'Lập trình hướng đối tượng', 20),
('Lập trình Web', 'HTML CSS JavaScript', 18),
('Mạng máy tính', 'Kiến thức mạng', 14),
('Hệ điều hành', 'Nguyên lý hệ điều hành', 16);

insert into teacher(full_name, email)
values
('Nguyễn Phạm A', 'nguyena@gmail.com'),
('Trần Văn B', 'tranb@gmail.com'),
('Lê Hoàng C', 'acbc@gmail.com'),
('Phạm Thái D', 'phamd@gmail.com'),
('Hoàng Xuân E', 'hoange@gmail.com');

insert into teacher_course(teacher_id, course_id)
values
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);

insert into enrollment(student_id, course_id, enroll_date)
values
(1,1,'2025-01-10'),
(1,2,'2025-01-11'),
(2,3,'2025-01-12'),
(3,1,'2025-01-13'),
(4,4,'2025-01-14'),
(5,5,'2025-01-15');

insert into score(student_id, course_id, mid_score, final_score)
values
(1,1,8.0,9.0),
(1,2,7.5,8.5),
(2,3,6.5,7.0),
(3,1,9.0,9.5),
(4,4,8.5,8.0),
(5,5,7.0,7.5);

update student
set email = 'newemail@gmail.com'
where student_id = 1;

update course
set course_description = 'Khóa học chuyên sâu về cơ sở dữ liệu'
where course_id = 1;

update score
set final_score = 9.8
where student_id = 1 and course_id = 1;

delete from score
where student_id = 5 and course_id = 5;

delete from enrollment
where student_id = 5 and course_id = 5;

select s.student_id, s.full_name, s.birth_date, s.email
from student s;

select t.teacher_id, t.full_name, t.email
from teacher t;

select c.course_id, c.course_name, c.course_description, c.total_sessions
from course c;

select tc.teacher_id, tc.course_id
from teacher_course tc;

select e.enroll_id, e.student_id, e.course_id, e.enroll_date
from enrollment e;

select sc.score_id, sc.student_id, sc.course_id, sc.mid_score, sc.final_score
from score sc;





