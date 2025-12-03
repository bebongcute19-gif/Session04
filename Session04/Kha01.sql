create schema Students;
create table Students.student(
    id serial primary key ,
    name varchar(50),
    age int,
    major varchar(50),
    gpa DECIMAL(3,2)
);
insert into Students.student(name, age, major, gpa)
values ('An',20,'CNTT',3.5),
       ('Bình',21,'Toán',3.2),
       ('Cường',22,'CNTT',3.8),
       ('Dương',20,'Vật lý',3.0),
       ('Em',21,'CNTT',2.9);
insert into Students.student(name, age, major, gpa)
values ('Hùng',23,'Hóa Học',3.4);
update Students.student set gpa= 3.6 where student.name= 'Bình';
delete from Students.student where student.gpa < 3.0;
select name, major from Students.student order by gpa desc ;
select distinct name from Students.student where major='CNTT';
select name, gpa from Students.student
where gpa between 3.0 and 3.6;
select name from Students.student
where name ilike 'C%';
select id, name,age,major,gpa from Students.student
order by id limit 3;
select id,name,age,major,gpa from Students.student
order by id limit 3 offset 1;