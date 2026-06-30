create database books;
 use books;
 
 create table books(
 book_id int primary key auto_increment,
 title varchar (50) not null,
 isbn varchar (20) unique,
 price decimal(8,2),
 published_date date,
 in_stock int default 1);
 
 insert into books (title,isbn,price,published_date,in_stock) value
 ('tamil','no001',450.00,'2020-05-21',1),
 ('english','no002',500.00,'2020-06-22',2),
 ('maths','no003',350.00,'2021-04-20',1),
 ('science','no004',400.00,'2019-04-15',1);
 
 select * from books;
 
 insert into books (title,isbn,price,published_date,in_stock) value
 ('social','no005',470.00,'2020-04-21',1);
 
 alter table books rename column title to book_title;
 
 alter table books modify column price float;
 
 alter table books add column author_name varchar(50) not null default 'unknown';
 
 update books set price = price*0.9 where published_date < '2020-06-22';
 
delete from books where in_stock=2;

alter table books auto_increment=101;

select book_title,price,published_date from books where book_title like 'maths' and price > 300 order by price desc;

create table members(
member_id int primary key auto_increment,
member_name varchar(100) not null,
join_date date not null default(curdate()));

select * from members;

select * from members where year (join_date)=2024 order by member_name asc;