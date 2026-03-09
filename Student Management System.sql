# Student Management System

# create StudentmanagementDB database for store data
create database StudentManagementDB;

use StudentmanagementDB;

# create the first table as students for students data
create table students (
	student_id int auto_increment primary key,
    student_name varchar (50),
    student_gender enum ("M", "F"),
    student_contact varchar(30),
    student_email varchar (50)
);

# create second table as subjects
create table subjects (
	subject_id int auto_increment primary key,
    subject_name varchar (50),
    subject_code varchar(10)
);

# create last table for marks management of each students
create table marks (
	mark_id int auto_increment primary key,
    student_id int,
    subject_id int,
    marks int,
    foreign key (student_id) 
    references students(student_id),
    foreign key (subject_id) 
    references subjects(subject_id)
);

# create a store procedure for insert of students data
delimiter $$
create procedure addStudent(
	student_name varchar(50),
	student_gender enum("M", "F"),
    student_contact varchar(50),
    student_email varchar(50)
)
begin 
	insert into students (student_name,student_gender,
    student_contact, student_email) values
    (student_name,student_gender,student_contact, 
     student_email);
end $$
delimiter ;

# call the addStudent store procedure
call addStudent("Sumit","M", "+919569833371",
"sumit@gmail.com"); 

call addStudent("Priyanshu Tiwari","M", "+917024392712",
"thetiwariji@gmail.com"); 

call addStudent("Ayush Mishra","M", "+919628961465",
"ayush00001111@gmail.com"); 

call addStudent("Prateek Pandey","M", "+919429846826",
"pp@gmail.com"); 

# check data is successfully inserted or not
select *from students;

# create store procedure for data input of the subjects table 
delimiter $$
create procedure addSubjects(subject_name varchar(50), 
subject_code varchar(50)) 
begin 
	insert into subjects (subject_name, subject_code) 
    values (subject_name, subject_code);
end $$
delimiter ;

call addSubjects ("java Pragramming Language", "SD-402");

# insert the subjects data from the manual method
insert into subjects (subject_name, subject_code) 
values ("Computer Fundamental", "SD-202"), 
("Database Management System", "SD-203"),
("C++ Programming Langugae", "SD-204");

select *from subjects;


# create store procedure for addmarks
delimiter $$
create procedure addMarks (student_id int, 
	subject_id int, 
	marks int
)
begin
	insert into marks (student_id, subject_id, marks) 
    values (student_id, subject_id, marks);
end $$
delimiter ;

call addMarks (4, 4, 89);

# manually add the marks details through insert query
insert into marks (student_id, subject_id, marks) 
values (1,1,90), (1,2,85), (1,3,92);

insert into marks (student_id, subject_id, marks) 
values (2,1,70), (2,2,78), (2,3,79);

insert into marks (student_id, subject_id, marks) 
values (3,1,75), (3,2,67), (3,3,69);

insert into marks (student_id, subject_id, marks) 
values (4,1,65), (4,2,85), (4,3,48);

# check data is inserted successfully or not
select *from marks;

# see the all students result with their name
select mark_id, marks, s.subject_name, st.student_name 
	from marks m
	inner join subjects s 
    on m.subject_id = s.subject_id 
    inner join students st 
    on m.student_id = st.student_id
    order by mark_id;

# top scorer ranking with the name id and total marks
select 
s.student_id, 
s.student_name,
sum(m.marks) as sum
from students s 
inner join marks as m 
on s.student_id = m.student_id
group by s.student_id, s.student_name
order by sum desc;

# only topper value use limit
select 
s.student_id, 
s.student_name,
sum(m.marks) as sum
from students s 
inner join marks as m 
on s.student_id = m.student_id
group by s.student_id, s.student_name
order by sum desc limit 1;

# average (percentage) marks of the student
select 
s.student_id, 
s.student_name,
sum(m.marks) as sum,
avg(m.marks) as average
from students s 
inner join marks as m 
on s.student_id = m.student_id
group by s.student_id, s.student_name
order by sum desc;

#total number of students
select count(student_id) as total_no_of_students from
students;


 