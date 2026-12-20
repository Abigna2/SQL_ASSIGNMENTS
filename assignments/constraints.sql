create database online_store;
use online_store;

-- 1. table users
create table Users (user_id int primary key, email varchar(50) unique);
-- inserting values 
insert into Users (user_id, email) values (1, 'abigna@gmail.com'),
										                      (2, 'ayaan@example.com'),
										                      (3, 'leo@example.com');
select * from Users;
            
-- 2. table products
create table Products(product_id int primary key, price decimal(10,2) check (price>0), created_at timestamp default current_timestamp);
-- inserting values
 INSERT INTO Products (product_id, price) values (101, 200.00),
											                           (102, 250.50),
										  		                       (103, 399.99);
select * from Products;
-- 1. table orders
create table Orders (order_id int primary key, user_id int, foreign key (user_id) references Users (user_id), order_total decimal(10,2) not null);
-- inserting values
insert into Orders (order_id, user_id, order_total) values (201, 1, 400.00),
														                               (202, 2, 250.50),
														                               (203, 1, 799.98);
select * from Orders;
-- drop table Orders;
-- 1. table order_items
create table OrderItems (order_item_id int primary key,
						order_id int, foreign key (order_id) references Orders (order_id),
                        product_id int, foreign key (product_id) references Products (product_id),
                         quantity int check (quantity >=1)
                        );	
-- inserting values
insert into OrderItems (order_item_id, order_id, product_id, quantity) values (1, 201, 101, 2),
																			                                        (2, 202, 102, 1),
																			                                        (3, 203, 103, 2);
select * from OrderItems;		

-- trying cases which won't run- 
-- 1. Table Users violations- Violates Primary key and unique constraint
insert into Users (user_id, email) values (1, 'abigna@gmail.com'); 
insert into Users (user_id, email) values (4, 'abigna@gmail.com');         

-- 2. Table Products Violations - Violates condition check price>0
insert into Products (product_id, price) values (101, 000.00); 
 
-- 3. Table Orders Violations - Violates foreign key constraint where there is no 999 user_id in Users table
insert into Orders (order_id, user_id, order_total) values (204, 999, 500.00);
 
--  null value constraint  
 insert into Orders (order_id, user_id, order_total) values (205, 1, NULL);
 

-- 4 table orderItems violations - Violates check>0
insert into OrderItems (order_item_id, order_id, product_id, quantity) values (6, 201, 101, 0);
 
-- Violates primary key duplictates-
insert into OrderItems (order_item_id, order_id, product_id, quantity) values (1, 201, 102, 2);
 
