
create table students.employees(
    id serial primary key ,
    full_name varchar(100) not null ,
    department varchar(100) not null ,
    position varchar(100) not null ,
    salary decimal(10,2) not null ,
    bonus decimal(10,2),
    join_year INT
);
DELETE FROM students.employees e
WHERE e.id NOT IN (
    SELECT MIN(id)
    FROM students.employees
    GROUP BY full_name, bonus, department, position, salary
);
update students.employees e set salary = salary*1.1
where department='IT' and salary < 18000000;
update students.employees e set bonus = 500000
where bonus is null;

select full_name,department,position,salary,bonus,join_year  from students.employees
where department in ('IT','HR') and join_year > 2020 and (salary + bonus)>15000000;
select full_name,department,position,(salary + bonus) as "Tong thu nhap",join_year  from students.employees
order by "Tong thu nhap" desc limit 3;
select full_name from students.employees
where full_name ilike 'Nguyễn%' or full_name ilike '%Hân';
select distinct department  from students.employees
where bonus is not null;
select full_name ,join_year from students.employees
where join_year between  2019 and 2022;