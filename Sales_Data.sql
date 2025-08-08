-- Create database
create database sales_db;

-- Use database
use sales_db;

-- Create Sales Data table
create table sales_data (
    order_id varchar(20),
    order_date date,
    customer_id varchar(20),
    customer_name varchar(100),
    product_id varchar(20),
    product_name varchar(100),
    category varchar(50),
    quantity int,
    price decimal(10,2),
    total_amount decimal(10,2)
);

-- Insert values on the Sales Data table
insert into sales_data 
(order_id, order_date, customer_id, customer_name, product_id, product_name, category, quantity, price, total_amount)
values
('S00001','1990-05-12','001','Alice Johnson','P0001','Wireless Mouse','Electronics',2,19.99,39.98),
('S00002','1985-08-23','002','Bob Smith','P0002','Bluetooth Speaker','Electronics',4,49.99,199.96),
('S00003','1992-12-15','003','Charlie Brown','P0003','Running Shoes','Footwear',5,89.50,447.5),
('S00004','1988-03-30','004','Diana Prince','P0004','Notebook','Stationery',3,2.99,8.97),
('S00005','1979-11-20','005','Ethan Hunt','P0005','Gaming Keyboard','Electronics',2,69.99,139.98),
('S00006','1993-07-10','006','Fiona Gallagher','P0006','Water Bottle','Home & Kitchen',1,39.99,39.99),
('S00007','1980-01-05','007','George Martin','P0007','Backpack','Accessories',3,19.99,59.97),
('S00008','1995-06-18','008','Hannah Lee','P0008','LED Monitor','Electronics',4,9.99,39.96),
('S00009','1987-09-09','009','Ivan Petrov','P0009','Office Chair','Furniture',2,129.99,259.98),
('S00010','1991-02-25','010','Julia Roberts','P0010','Sunglasses','Accessories',1,149.99,149.99);

-- Basic select queries
-- show all data
select * from sales_data;

-- select only needed columns
select order_id, customer_name, order_date from sales_data;

-- Filter results
select * 
from sales_data
where quantity > 4;

-- Sort by highest sales
select order_id, total_amount
from sales_data
order by total_amount desc;

-- Filter by date range
select * 
from sales_data
where order_date between '1985-08-23' and '1991-02-25';

-- Total sales by category
select category, sum(total_amount) as total_sales
from sales_data
group by category
order by total_sales DESC;

-- Create Customers table
create table Customers
(cust_id varchar(30), 
cust_name varchar(30),
cust_email varchar(30));

-- Insert values on the Customers table
insert into Customers 
(cust_id, cust_name, cust_email)
values 
('001','Alice Johnson','alice.johnson@yopmail.com'),
('002','Bob Smith','bob.smith@yopmail.com'),
('003','Charlie Brown','charlie.brown@yopmail.com'),
('004','Diana Prince', 'diana.prince@yopmail.com'),
('005','Ethan Hunt','ethan.hunt@yopmail.com'),
('006','Fiona Gallagher','fiona.gallagher@yopmail.com'),
('007','George Martin','george.martin@yopmail.com'),
('008','Hannah Lee','hannah.lee@yopmail.com'),
('009','Ivan Petrov','ivan.petrov@yopmail.com'),
('010','Julia Roberts','julia.roberts@yopmail.com');

-- Inner Join
select s.order_id, s.customer_name, c.cust_email
from sales_data s
inner join customers c on s.customer_id = c.cust_id;

-- Left Join
select s.order_id, s.customer_name, c.cust_email
from sales_data s
left join customers c on s.customer_id = c.cust_id;

-- Right Join
select s.order_id, s.customer_name, c.cust_email
from sales_data s
right join customers c on s.customer_id = c.cust_id;

-- Subqueries
select customer_name, total_amount
from sales_data
where total_amount > (
    select avg(total_amount)
    from sales_data
);

-- Create view for analysis
create view category_sales_summary as
select category, sum(total_amount) as total_sales
from sales_data
group by category;

-- Optimize Queries with Indexes
-- Create index on customer_id
create index idx_customer_id on sales_data(customer_id);

-- Index on category for grouping
create index idx_category on sales_data(category);
