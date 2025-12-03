create schema quanlysinhvien;
create table quanlysinhvien.students(
    id serial primary key ,
    full_name varchar(50),
    gender varchar(50),
    birth_year int,
    major varchar(50),
    gpa decimal(10,1)
);
insert into  quanlysinhvien.students(full_name, gender, birth_year, major, gpa)VALUES
                                         ('Nguyễn Văn A','Nam','2002','CNTT',3.6),
                                         ('Trần Thị Bích Ngọc','Nữ','2001','Kinh tế',3.2),
                                         ('Lê Quốc Cường','Nam','2003','CNTT',2.7),
                                         ('Phạm Minh Anh','Nữ','2000','Luật',3.9),
                                         ('Nguyễn Văn A','Nam','2002','CNTT',3.6),
                                         ('Lưu Đức Tài','2004','2004','Cơ khí',null),
                                         ('Võ Thị Thu Hằng','Nữ','2001','CNTT',3.0);

insert into  quanlysinhvien.students(full_name, gender, birth_year, major, gpa)VALUES
                                        ('Phan Hoàng Nam','Nam','2003','CNTT',3.8);
update quanlysinhvien.students set gpa = 3.4 where students.full_name = 'Lê Quốc Cường';
delete from quanlysinhvien.students where students.gpa is null ;
select full_name,gender,birth_year,major,gpa from quanlysinhvien.students
where gpa >= 3.0 and major='CNTT' limit 3;
select distinct major from quanlysinhvien.students;
select full_name,gender,birth_year,major,gpa from quanlysinhvien.students
where major='CNTT' order by gpa desc , full_name asc;
select full_name,gender,birth_year,major,gpa from quanlysinhvien.students
where full_name ilike 'Nguyễn%';
select full_name,gender,birth_year,major,gpa from quanlysinhvien.students
where birth_year between 2001 and 2004;
