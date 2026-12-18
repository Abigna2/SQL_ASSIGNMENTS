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

            