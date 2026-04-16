create database Products_db ;
use Products_db;

create table products (
	productId varchar(10) primary key not null,
    productName varchar(70) not null ,
    size varchar(5),
    price int
);


insert into products(productId, productName, size, price)
values
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000);

-- đổi giá sp 2
update products 
set price = 400000
where productId = 'P02';
-- update giá tăng 10%
update products 
set price = price * 1.1
where productId is not null;
-- xoá sp 3
DELETE FROM products 
WHERE productId = 'P03';
-- in bảng
select * from products;
-- in bảng tên và size
select productName, size 
from products;
-- in sp giá hơn 300000
select * from products
where price>300000;



