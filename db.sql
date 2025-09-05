create database md4_ss5_ex05;
use md4_ss5_ex05;
create table Product
(
    id          int primary key auto_increment,
    productName varchar(100) not null,
    price       float        not null,
    stock       int          not null,
    description varchar(100)
);
INSERT INTO Product (productName, price, stock, description)
VALUES ('iPhone 15 Pro Max', 1299.99, 50, 'Apple smartphone mới nhất'),
       ('Samsung Galaxy S24 Ultra', 1199.50, 40, 'Điện thoại flagship của Samsung'),
       ('MacBook Air M2', 999.00, 30, 'Laptop siêu nhẹ của Apple'),
       ('Dell XPS 13', 899.99, 25, 'Ultrabook mạnh mẽ, mỏng nhẹ'),
       ('Sony WH-1000XM5', 399.99, 60, 'Tai nghe chống ồn hàng đầu'),
       ('iPad Pro 12.9', 1099.99, 20, 'Máy tính bảng cao cấp của Apple'),
       ('Asus ROG Strix G16', 1599.00, 15, 'Laptop gaming hiệu năng cao'),
       ('Logitech MX Master 3S', 129.99, 100, 'Chuột không dây cao cấp cho dân văn phòng'),
       ('Kindle Paperwhite', 149.99, 80, 'Máy đọc sách tiện lợi của Amazon'),
       ('LG OLED C3 55inch', 1799.00, 10, 'Smart TV OLED cao cấp');
create table productCart
(
    id        int primary key auto_increment,
    productId int not null,
    quantity  int not null,
    foreign key (productId) references product (id)
);
delimiter $$
create procedure getProducts()
begin
select * from product;
end $$
delimiter $$
call getProducts();


delimiter $$
create procedure updateQuantity(productId_in int, quantity_in int)
begin
update productCart set quantity = quantity+ quantity_in where productId = productId_in;
end $$
delimiter $$
delimiter $$
create procedure postUpdateProductCart(productId_in int, quantity_in int)
begin
update productCart set quantity = quantity_in where productId = productId_in;
end $$
delimiter $$

delimiter $$
create procedure getCartProducts()
begin
select * from productCart;
end $$
delimiter $$

delimiter $$
create procedure addToCart(product_id_in int, quantity_in int)
begin
insert into productCart(productId, quantity) VALUES ( product_id_in,  quantity_in);
end $$
delimiter $$

delimiter $$
create procedure isProductExist(productId_in int)
begin
select * from productCart where productId= productId_in;
end $$
delimiter $$

delimiter $$
create procedure countCartProducts()
begin
select sum(c.quantity) as counter,
       sum(c.quantity* p.price) from productCart c
                                         join product p on c.productId = p.id;
end $$
delimiter $$
call countCartProducts();
delimiter $$
create procedure deleteProduct(id_in int)
begin
delete from productCart where productId = id_in;
end $$
delimiter $$