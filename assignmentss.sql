-- DQL assignment, 18-12-2026

-- Build and query relational tables using SQL DQL statements, applying column projection, row selection, NOT NULL, and UNIQUE constraints.

-- You are developing a simple product‑catalog database for a small online store. The store needs a Products table that guarantees essential fields are always provided, and a Categories table that ensures each category name is unique. After defining the schema, you will retrieve specific information using SELECT statements that illustrate projection and selection.

-- Tasks / Requirements
-- DONE Create a table Products with at least four columns (e.g., product_id, name, price, category_id). Apply NOT NULL to all columns except category_id.
-- DONE Create a table Categories with at least two columns (e.g., category_id, category_name). Apply a UNIQUE constraint to category_name.
-- DONE Insert a minimum of three rows into each table so that the data can be queried meaningfully.
-- DONE Write a SELECT query that projects only the name and price columns from Products.
-- DONE Write a SELECT query that selects rows from Products where price is greater than a chosen threshold.
-- DONE Write a SELECT query that joins Products and Categories to display each product’s name together with its category_name, using projection for the two columns and a selection condition on a specific category.

CREATE DATABASE online_store;

create table products(product_id int, product_name varchar(20), category_id int, price float);
ALTER TABLE products MODIFY product_id int not null,
					 MODIFY product_name varchar(20) not null,
                     MODIFY price float not null;
                     
describe products;
-- drop database online_store;

create table categories(category_id int, category_name varchar(30) unique);
describe categories;

insert into products (product_id, product_name, price, category_id) values 
  (1, 'Pen', 10, 1),
  (2, 'Notebook', 50, 1),
  (3, 'Mouse', 200, 2),
   (4, 'Keychain', 30, null); 
select * from products;

insert into categories (category_id, category_name) values 
            (1, 'Stationery'),
            (2, 'Electronics'),
            (3, 'Accessories');
select * from categories;

-- Projection query for products
select  product_name, price from products;
-- selection
select * from products where price>30;

-- TOOK HELP FROM BOT FOR TOPICS--> INNER JOIN,  ALIASES
select p.product_name, c.category_name
from products p
inner join categories c
on p.category_id= c.category_id
where c.category_name='Stationery';
drop database online_store;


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

-- 3. table orders
create table Orders (order_id int primary key, user_id int, foreign key (user_id) references Users (user_id), order_total decimal(10,2) not null);
-- inserting values
insert into Orders (order_id, user_id, order_total) values (201, 1, 400.00),
														   (202, 2, 250.50),
														   (203, 1, 799.98);
select * from Orders;
-- drop table Orders;
-- 4. table order_items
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
insert into Orders (order_id, user_id, order_total) values (205, 1, NULL);

-- 4 table orderItems violations - Violates check 
insert into OrderItems (order_item_id, order_id, product_id, quantity) values (6, 201, 101, 0);
-- primary key constraint 
-- Violating PRIMARY KEY constraint (duplicate order_item_id)
insert into OrderItems (order_item_id, order_id, product_id, quantity) values (1, 201, 102, 2);


-- records-50, columns - customer id, customer name, order name, order status, price, rating
-- first overall
-- for each categorical data use aggregated func and bring 5 columns -sum, count, min, max, avg
-- in progress, delivered, cancel
-- 3 records plus one numerical column
-- 18 queries
drop database online_store;
drop database sales;

create database retail_store;
-- 1. Create the schema
create database retail_store;

use retail_store;

create table  sales ( id int primary key auto_increment,
					  product_name varchar(100),
				      category varchar(50),
					  quantity int,
                      unit_price decimal(10,2),
					  sale_date date,
                      salesperson varchar(50)
);

-- 2. Populate the table

insert into sales (product_name, category, quantity, unit_price, sale_date, salesperson) values
('Face Cream', 'Beauty', 3, 50, '2026-01-05', 'Rahul'),
('T-Shirt', 'Clothing', 2, 500, '2026-01-08', 'Priya'),
('USB Cable', 'Electronics', 1, 30, '2026-01-12', 'Amit'),
('Jeans', 'Clothing', 1, 500, '2026-01-15', 'Sneha'),
('Shampoo', 'Beauty', 2, 50, '2026-01-20', 'Rahul'),
('Lipstick', 'Beauty', 1, 30, '2026-02-02', 'Priya'),
('Socks', 'Clothing', 2, 25, '2026-02-06', 'Amit'),
('Earphones', 'Electronics', 4, 25, '2026-02-10', 'Sneha'),
('Smartwatch', 'Electronics', 2, 300, '2026-02-14', 'Kiran'),
('Shirt', 'Clothing', 4, 50, '2026-02-18', 'Rahul'),
('Trousers', 'Clothing', 2, 50, '2026-02-22', 'Priya'),
('Face Wash', 'Beauty', 3, 25, '2026-03-01', 'Amit'),
('Headphones', 'Electronics', 3, 500, '2026-03-05', 'Sneha'),
('Scarf', 'Clothing', 4, 30, '2026-03-09', 'Kiran'),
('Bluetooth Speaker', 'Electronics', 4, 500, '2026-03-13', 'Rahul'),
('Jacket', 'Clothing', 3, 500, '2026-03-17', 'Priya'),
('Dress', 'Clothing', 4, 25, '2026-03-21', 'Amit'),
('Phone Case', 'Electronics', 2, 25, '2026-03-25', 'Sneha'),
('Cap', 'Clothing', 2, 25, '2026-04-02', 'Kiran'),
('Wireless Mouse', 'Electronics', 3, 300, '2026-04-06', 'Rahul'),
('Perfume', 'Beauty', 1, 500, '2026-04-10', 'Priya'),
('Kurta', 'Clothing', 2, 50, '2026-04-14', 'Amit'),
('Leggings', 'Clothing', 4, 30, '2026-04-18', 'Sneha'),
('Handbag', 'Clothing', 1, 300, '2026-04-22', 'Kiran'),
('Face Serum', 'Beauty', 1, 50, '2026-05-01', 'Rahul'),
('Smartphone', 'Electronics', 2, 500, '2026-05-05', 'Priya'),
('Moisturizer', 'Beauty', 2, 25, '2026-05-09', 'Amit'),
('Hair Dryer', 'Beauty', 1, 500, '2026-05-13', 'Sneha'),
('Keyboard', 'Electronics', 1, 30, '2026-05-17', 'Kiran'),
('Hair Oil', 'Beauty', 3, 300, '2026-05-21', 'Rahul'),
('Laptop', 'Electronics', 4, 300, '2026-06-01', 'Priya'),
('Body Lotion', 'Beauty', 3, 30, '2026-06-05', 'Amit'),
('Power Bank', 'Electronics', 2, 50, '2026-06-09', 'Sneha'),
('Jeans', 'Clothing', 3, 50, '2026-06-13', 'Kiran'),
('Makeup Kit', 'Beauty', 3, 300, '2026-06-17', 'Rahul'),
('Hair Straightener', 'Beauty', 3, 300, '2026-06-21', 'Priya'),
('Nail Polish', 'Beauty', 3, 25, '2026-07-02', 'Amit'),
('Sunscreen', 'Beauty', 4, 50, '2026-07-06', 'Sneha'),
('Trousers', 'Clothing', 4, 30, '2026-07-10', 'Kiran'),
('Face Cream', 'Beauty', 1, 50, '2026-07-14', 'Rahul'),
('T-Shirt', 'Clothing', 2, 25, '2026-07-18', 'Priya'),
('Smartwatch', 'Electronics', 3, 300, '2026-07-22', 'Amit'),
('Handbag', 'Clothing', 1, 300, '2026-08-01', 'Sneha'),
('Scarf', 'Clothing', 1, 25, '2026-08-05', 'Kiran'),
('USB Cable', 'Electronics', 1, 30, '2026-08-09', 'Rahul'),
('Laptop', 'Electronics', 4, 300, '2026-08-13', 'Priya'),
('Perfume', 'Beauty', 3, 500, '2026-08-17', 'Amit'),
('Bluetooth Speaker', 'Electronics', 3, 300, '2026-08-21', 'Sneha'),
('Smartphone', 'Electronics', 2, 500, '2026-09-01', 'Kiran'),
('Face Wash', 'Beauty', 3, 25, '2026-09-05', 'Rahul');

select * from sales;

-- 3. Basic aggregation queries (no group by)

-- total revenue (quantity * unit_price)
select sum(quantity * unit_price) as revenue from sales;

-- average unit price
select avg(unit_price) from sales;

-- min max in a single transaction
select min(quantity) as min, max(quantity) as max from sales;

-- checking record count
select count(*) as total_records
from sales; -- 50

-- Grouped aggregation queries

-- Produce a report showing total revenue per category.
select category, sum(quantity * unit_price) as revenue
from sales 
group by category;

-- Produce a report showing average quantity sold per salesperson.
select salesperson, avg(quantity) from sales
group by salesperson;

-- List each product_name with its total units sold and total revenue, ordered by revenue descending.
-- select product_name, sum(quantity) as total_units, sum(quantity*unit_price) as total_revenue 
-- from sales
-- group by sum(quantity*unit_price); -- wrong

select product_name, sum(quantity) as total_units, sum(quantity * unit_price) as total_revenue
from sales
group by product_name
order by total_revenue DESC;

-- total revenue exceeds the overall average revenue
-- select category from sales
-- having 22470.00 >186.300000; --no hardcoded values

-- total revenue exceeds the overall average revenue
select category, sum(quantity * unit_price) as revenue
from sales
group by category having sum(quantity * unit_price) > 
(select avg(quantity * unit_price) from sales);

-- counts the number of sales transactions that occurred in the most recent month in the dataset.
select max(sale_date) as sales from sales;

select count(*) as total_transactions from sales
where year(sale_date) = year((select max(sale_date) from sales))
AND MONTH(sale_date) = MONTH((SELECT MAX(sale_date) FROM sales));

-- Combined aggregation and ordering
-- Retrieve the top three salespersons by total revenue, showing each salesperson’s name and total revenue.
select salesperson, sum(quantity*unit_price) as total_revenue from sales
group by salesperson
order by total_revenue DESC
LIMIT 3;

-- Create a view named category_sales_summary that encapsulates the per‑category revenue and transaction count.

CREATE VIEW category_sales_summary AS
SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue,
    COUNT(*) AS transaction_count
FROM sales
GROUP BY category;

SELECT * FROM category_sales_summary;

SELECT
    category,
    total_revenue,
    transaction_count,
    total_revenue / transaction_count AS avg_revenue_per_transaction
FROM category_sales_summary
WHERE total_revenue / transaction_count > 500;