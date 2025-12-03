create schema qlsthuvien;
CREATE TABLE qlsthuvien.books (
                       id INT PRIMARY KEY,
                       title VARCHAR(150) NOT NULL,
                       author VARCHAR(100) NOT NULL,
                       category VARCHAR(50) NOT NULL,
                       publish_year INT NOT NULL,
                       price INT NOT NULL,
                       stock INT NULL
);
INSERT INTO qlsthuvien.books (id, title, author, category, publish_year, price, stock) VALUES
                                                                                (1, 'Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
                                                                                (2, 'Học SQL qua ví dụ', 'Trần Thị Hạnh', 'CSDL', 2020, 125000, 12),
                                                                                (3, 'Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
                                                                                (4, 'Phân tích dữ liệu với Python', 'Lê Quốc Bảo', 'CNTT', 2022, 180000, NULL),
                                                                                (5, 'Quản trị cơ sở dữ liệu', 'Nguyễn Thị Minh', 'CSDL', 2021, 150000, 5),
                                                                                (6, 'Học máy cho người mới bắt đầu', 'Nguyễn Văn Nam', 'AI', 2023, 220000, 8),
                                                                                (7, 'Khoa học dữ liệu cơ bản', 'Nguyễn Văn Nam', 'AI', 2023, 220000, NULL);
--Chuẩn hóa dữ liệu
delete from qlsthuvien.books where id not in (select min(books.id) from qlsthuvien.books group by books.title,books.author,books.publish_year);
--Cập nhật giá:
    update qlsthuvien.books SET price = books.price*1.1 where books.publish_year >=2021 and books.price<200000;
--
update qlsthuvien.books SET stock= 0 where books.stock is null;
--
select title, author, category, publish_year, price, stock from qlsthuvien.books
where category in ('CNTT','AI') and price between 100000 and 250000;
--
select title, author, category, publish_year, price, stock from qlsthuvien.books
order by price desc , title asc ;
--
select title, author, category, publish_year, price, stock from qlsthuvien.books
where title ilike '%học%';
--
select distinct category from qlsthuvien.books
where publish_year >2020;
--
select title, author, category, publish_year, price, stock from qlsthuvien.books
limit 2 offset 1;