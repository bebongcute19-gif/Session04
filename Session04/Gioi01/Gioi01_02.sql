create schema qlhbsv;
create table qlhbsv.student(
                                 id serial primary key ,
                                 name varchar(50),
                                 age int,
                                 major varchar(50),
                                 gpa DECIMAL(3,2)
);
create table qlhbsv.scholarships(
    id serial primary key ,
    student_id int references qlhbsv.student(id),
    name varchar(50),
    amount decimal(10,2),
    year int
);

insert into qlhbsv.student(name, age, major, gpa)
values ('An',20,'CNTT',3.5),
       ('Bình',21,'Toán',3.2),
       ('Cường',22,'CNTT',3.8),
       ('Dương',20,'Vật lý',3.0),
       ('Em',21,'CNTT',2.9);
insert into qlhbsv.scholarships(student_id, name, amount, year) VALUES
                                                                    (1,'Học bổng xuất sắc',1000,2025),
                                                                    (3,'Học bổng xuất sắc',1200,2025),
                                                                    (2,'Học bổng khuyến khích',500,2025),
                                                                    (4,'Học bổng khuyến khích',400,2025);
--Thêm học bổng mới cho sinh viên "Em" với tên "Học bổng khuyến khích" và giá trị 450 cho năm 2025
insert into qlhbsv.scholarships(student_id, name, amount, year) VALUES
                                                                    ((select student.id from qlhbsv.student where student.name='Em'),
                                                                     'Học bổng khuyến khích',
                                                                     450,2025
                                                                    );
--Cập nhật GPA của sinh viên có học bổng "Học bổng xuất sắc" lên 4.0
update qlhbsv.student SET gpa =4.0 where id in (select student_id from qlhbsv.scholarships where scholarships.name='Học bổng xuất sắc');
--Xóa các học bổng của sinh viên có GPA < 3.0
delete from qlhbsv.scholarships where scholarships.student_id in (select id from qlhbsv.student where gpa<3.0);
--Liệt kê tên sinh viên, chuyên ngành, tên học bổng và số tiền của các học bổng năm 2025, sắp xếp theo số tiền giảm dần
select s.name as "tên sinh viên",s.major as "chuyên ngành", ss.name as "tên học bổng",ss.amount as "số tiền"
from qlhbsv.scholarships ss join qlhbsv.student s on s.id = ss.student_id
where ss.year = 2025 order by ss.amount desc ;
--Liệt kê các sinh viên có nhiều hơn 1 học bổng (sử dụng GROUP BY và HAVING)
SELECT
    s.id,
    s.name,
    COUNT(sc.id) AS so_luong_hoc_bong
FROM qlhbsv.student s
         JOIN qlhbsv.scholarships sc
              ON sc.student_id = s.id
GROUP BY s.id, s.name
HAVING COUNT(sc.id) > 1;
-- Liệt kê sinh viên có tên chứa chữ 'C' và nhận học bổng > 1000
SELECT
    s.id,
    s.name
FROM qlhbsv.student s
         JOIN qlhbsv.scholarships sc
              ON sc.student_id = s.id
where s.name ilike '%C%' and sc.amount>1000;
--Hiển thị 2 sinh viên đầu tiên theo GPA giảm dần, sử dụng LIMIT/OFFSET
select name from qlhbsv.student order by gpa desc limit 2;
