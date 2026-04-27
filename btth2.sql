create database shop_products;
use shop_products;

create table customers (
	customer_id int primary key auto_increment,
    customer_name varchar(100) not null,
    phone varchar(13) not null unique,
    address varchar(100) not null,
    email varchar(100) not null unique
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
	product_price decimal(10,2),
    stock int not null,
    product_category varchar(100)
);

create table orders (
	order_id int primary key auto_increment,
    customer_id int not null,
    foreign key (customer_id) references customers (customer_id),
    product_id int not null,
    foreign key (product_id) references products (product_id),
    order_date date not null,
    order_status varchar(100),
    order_quantity int not null
);

insert into customers (customer_name, phone, address, email) 
values
	('Nguyễn Văn A', '0912345678', 'Hà Nội', 'a@gmail.com'),
	('Trần Thị B', '0912345679', 'Hải Phòng', 'b@gmail.com'),
	('Nguyễn Văn C', '0912345680', 'Đà Nẵng', 'c@gmail.com'),
	('Lê Văn D', '0912345681', 'Hà Nội', 'd@gmail.com'),
	('Phạm Thị E', '0912345682', 'TP HCM', 'e@gmail.com');
    
insert into products (product_name, product_price, stock, product_category) 
values
	('Coca Cola', 10000, 50, 'Nước giải khát'),
	('Pepsi', 12000, 30, 'Nước giải khát'),
	('Trà sữa', 45000, 20, 'Nước giải khát'),
	('Bánh mì', 15000, 0, 'Đồ ăn'),
	('Cà phê', 50000, 10, 'Nước giải khát'),
	('Sữa tươi', 8000, 40, 'Thực phẩm');
    
insert into orders (customer_id, product_id, order_quantity, order_date, order_status)
values
	(1, 1, 2, '2026-04-20', 'Đã giao'),
	(2, 2, 1, '2026-04-21', 'Đang xử lý'),
	(1, 3, 3, '2026-04-22', 'Đã giao'),
	(3, 1, 1, '2026-04-23', 'Đã hủy'),
	(4, 5, 2, '2026-04-24', 'Đã giao');
    
select * from customers;
select * from orders;
select * from products;
    
-- 1. Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
select * 
from products
where product_category = 'Nước giải khát' 
	and product_price between 10000 and 50000
    and stock > 0;
    
-- 2. Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
select *
from customers
where customer_name like 'Nguyễn%' or address = 'Hà Nội';

-- 3. In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
select order_id, order_date, order_status, customer_name
from orders as o
join customers as c
on c.customer_id = o.customer_id
order by order_date desc;

-- 4. Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
select customer_name, order_date, product_name, order_quantity, product_price
from orders as o
join customers as c
on o.customer_id = c.customer_id
join products as p
on o.product_id = p.product_id;

-- 5. Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
select *
from orders as o
right join customers as c
on o.customer_id = c.customer_id;