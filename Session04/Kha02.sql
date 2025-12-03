create table students.products(
    id serial primary key ,
    name varchar(50),
    category varchar(50),
    price decimal(10,2),
    stock int
);
insert into students.products(name, category, price, stock) VALUES
                                                                ('Laptop Dell','Electronics',1500.00,5),
                                                                ('Chuột Logitech','Electronics',25.50,50),
                                                                ('Bàn phím Razer','Electronics',120.00,20),
                                                                ('Tủ lạnh LG','Home Appliances',800.00,3),
                                                                ('Máy giặt SamSung','Home Appliances',600.00,2);
insert into students.products(name, category, price, stock) VALUES
                                                                ('Điều hòa Panasonic','Home Appliances',400.00,10);
update students.products set stock= 7 where products.name='Laptop Dell';
delete from students.products where products.stock=0;
select name,category,price,stock from students.products
order by price;
select distinct category from students.products;
select name,category,price,stock from students.products
where price between 100 and 1000;
select name,category,price,stock from students.products
where name ilike ('%LG%') or  name ilike ('%SamSung%');
select name,category,price,stock from students.products
order by price desc limit 2;
select name,category,price,stock from students.products
order by price desc limit 2 offset 1;