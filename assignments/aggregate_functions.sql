-- 1. Create the schema
create database sales;

use sales;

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
select avg(unit_price) as average_unit_price from sales;

-- min max in a single transaction
select min(quantity) as min, max(quantity) as max from sales;

-- checking record count
select count(*) as total_records
from sales; -- 50

-- 4. Grouped aggregation queries

-- Produce a report showing total revenue per category.
select category, sum(quantity * unit_price) as revenue
from sales 
group by category;

-- Produce a report showing average quantity sold per salesperson.
select salesperson, avg(quantity) AS average_quantity
from sales
group by salesperson;

-- List each product_name with its total units sold and total revenue, ordered by revenue descending.

select product_name, sum(quantity) as total_units, sum(quantity * unit_price) as total_revenue
from sales
group by product_name
order by total_revenue DESC;

-- 5. Filtered aggregation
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

-- 6. Combined aggregation and ordering
-- Retrieve the top three salespersons by total revenue, showing each salesperson’s name and total revenue.
select salesperson, sum(quantity*unit_price) as total_revenue from sales
group by salesperson
order by total_revenue DESC
LIMIT 3;

-- 7. Create a view named category_sales_summary that encapsulates the per‑category revenue and transaction count.

CREATE OR REPLACE VIEW category_sales_summary AS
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