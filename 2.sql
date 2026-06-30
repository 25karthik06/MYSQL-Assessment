CREATE TABLE persons (
    id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    phone VARCHAR(15) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY (id)
);

desc persons;

create table students(
id int not null,
reg_no int ,
name varchar(20),
dept varchar(20),
email varchar(30),
phone varchar(15),
address varchar(30),
date_of_birth date,
PRIMARY KEY (reg_no));

drop table students;

select * from students;

desc students;

alter table students change column phone moblie varchar(15);

alter table students change column reg_no reg_no int null,drop primary key;
alter table students change column id id int not null auto_increment,add primary key(id);

alter table students change column id id int null,drop primary key;
alter table students change column reg_no reg_no int not null,add primary key(reg_no);

alter table students change column id id int not null auto_increment;
alter table students modify id int unique;
alter table students modify id int auto_increment;
alter table students change column id id int null;
alter table students drop index id;
desc students;

create table employee (
id int unique auto_increment,
emp_no int,
empname varchar(20),
emp_dob date,
email varchar(30),
address varchar(30),
primary key(emp_no));
drop table employee;
alter table employee add column phone varchar(15) after email;
alter table employee change column address location varchar(40);
alter table employee modify location char(25) unique;
desc employee;
alter table employee drop index location;
show tables;
drop table students,employee;
desc persons;


select * from persons;
insert into persons (id,person_name,birth_date,phone) values 
(1,'karthik',"2006-06-25",7867042515),
(2,'k3',"2002-06-21",1234567890);
truncate persons;

create table student(id int unique auto_increment,
reg_no int primary key,
name varchar(15),
grade varchar(5));
-- drop table st;
select * from student;
insert into student (reg_no,name,grade) values (101,'karthik','A'),(102,'k3','A'),(103,'pain','A');


create table students(id int unique auto_increment,
regno int primary key,
name varchar(20),
dob date);

select * from students;
desc students;
insert into students (regno,name,dob) values (101,'karthik','2006-06-25'),(102,'k3','2002-06-21'),(103,'pain','2026-06-25');
delete from students where name="karthik" and regno="104";

delete from student where regno=104 or name='jana';
delete from student where regno and name is null;
select * from student where name is null;
select * from student where name is not null;
delete name from students where regno=103;

update students name="karthik k" where regno=101;
