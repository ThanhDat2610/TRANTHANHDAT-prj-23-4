-- Tạo database
create database miniprojectss8;
use miniprojectss8;

-- Bảng customers
create table customers(
    customer_id int primary key auto_increment,
    fullName varchar(50) not null,
    email varchar(50) not null unique,
    gender int default 1 not null check (gender in (0,1)),
    DOB date
);

-- Bảng category
create table category(
    category_id int primary key auto_increment,
    category_name varchar(50) not null
);

-- Bảng products
create table products(
    product_id int primary key auto_increment,
    product_name varchar(50) not null,
    product_price decimal(10,2) check (product_price >= 0) default 1,
    category_id int not null,
    foreign key (category_id) references category(category_id)
);

-- Bảng orders
create table orders(
    order_id int primary key auto_increment,
    customer_id int not null,
    order_date datetime,
    foreign key (customer_id) references customers(customer_id)
);

-- Bảng order_details
create table order_details(
    order_id int not null,
    product_id int not null,
    quantity int check (quantity >= 0),
    price decimal(10,2) check (price >= 0),
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

-- Insert customers
insert into customers (fullName, gender, email, DOB) values 
('Nguyen Van A', 0, 'a@gmail.com', '2000-01-01'),
('Tran Thi B', 0, 'b@gmail.com', '1998-05-12'),
('Le Van C', 0, 'c@gmail.com', '2005-07-20'),
('Pham Thi D', 1, 'd@gmail.com', '2002-03-15'),
('Hoang Van E', 1, 'e@gmail.com', '1995-11-30');

-- Insert category (FIX)
insert into category (category_name) values
('Thiet bi dien tu'),
('Thoi trang'),
('Gia dung');

-- Insert products (FIX category_id)
insert into products (product_name, product_price, category_id) values
('Laptop', 2000, 1),
('Phone', 1000, 1),
('Tablet', 800, 1),
('T-shirt', 20, 2),
('Jeans', 40, 2),
('Noi com', 50, 3),
('May xay', 70, 3);

-- Insert orders
insert into orders (customer_id, order_date) values
(1, '2024-01-01'),
(2, '2024-02-01'),
(3, '2024-03-01'),
(1, '2024-04-01'),
(5, '2024-05-01');

-- Insert order_details (FIX tên bảng)
insert into order_details (order_id, product_id, quantity, price) values
(1,1,1,2000),
(1,2,2,1000),
(2,4,3,20),
(3,1,1,2000),
(4,6,2,50),
(5,3,1,800);

-- Test
select * from products;
select * from order_details;

-- Update
update products 
set product_price = 10000
where product_id = 2;

-- Delete
delete from order_details
where price < 100;

-- CASE WHEN
select fullName, email,
case
    when gender = 1 then 'Nam'
    else 'Nu'
end as gioi_tinh
from customers;

-- Tính tuổi
select *, year(now()) - year(DOB) as tuoi
from customers
order by tuoi asc
limit 3;

-- 5.3
select order_id, order_date 
from orders o
join customers c on o.customer_id = c.customer_id;

-- 5.4 
select c.category_id, c.category_name, count(product_id) as 'so luong'
from category c 
join products p on c.category_id = p. category_id
group by c.category_id, c.category_name
having count(product_id) >= 2;

-- 5.5 
 
 select * from products
 where product_price >( select avg(product_price) from products);
 
 -- 5.6 
 select * from customers c
 where customer_id not in(select customer_id from orders where c.customer_id = o.customer_id)