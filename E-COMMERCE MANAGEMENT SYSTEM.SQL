create database e_commerce_systems;
use e_commerce_systems;


create table users(
id INT PRIMARY KEY AUTO_INCREMENT ,
name VARCHAR(50),
email VARCHAR(50) UNIQUE
);
CREATE TABLE products(
 id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50),
price DECIMAL(10,2),
stock INT
);
CREATE TABLE orders(
id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
total_amount DECIMAL(10,2),
order_date DATE,
FOREIGN KEY (user_id ) REFERENCES users(id)
);   
CREATE TABLE order_item(
id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT ,
product_id INT,
quantity INT,
FOREIGN KEY (order_id ) REFERENCES orders(id),
FOREIGN KEY (product_id) REFERENCES products(id)
);
CREATE TABLE payment(
id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
status VARCHAR(50),
payment_method VARCHAR(50),
FOREIGN KEY (order_id ) REFERENCES orders(id)
);
INSERT INTO users (id, name, email) VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com');
INSERT INTO products (id, name, price, stock) VALUES
(1, 'T-shirt', 25.00, 100),
(2, 'Shoes', 50.00, 200),
(3, 'Watch', 120.00, 50),
(4, 'Bag', 80.00, 70);
INSERT INTO orders (id, user_id, order_date, total_amount) VALUES
(1, 1, '2025-04-01', 50.00),
(2, 2, '2025-04-05', 120.00),
(3, 3, '2025-04-07', 240.00);
INSERT INTO order_item (id, order_id, product_id, quantity) VALUES
(1, 1, 1, 2),
(2, 2, 3, 1),
(3, 3, 2, 3);
INSERT INTO payment (id, order_id, payment_method, status) VALUES
(1, 1, 'Card', 'Paid'),
(2, 2, 'Cash', 'Pending'),
(3, 3, 'UPI', 'Paid');
-- GET ALL ORDER BY CUSTOMER NAME -- 
select o.id AS order_id, u.name AS customer_name ,o.total_amount,o.order_date from
orders o join users u 
on o.user_id=u.id;

-- Top 5 Selling Product-- 

select p.name,sum(oi.quantity) AS Total_sold
from order_item oi join products p 
on oi.product_id= p.id
group by p.name
order by Total_sold desc
limit 5;

--  Total Sales In April Month

select sum(total_amount) AS total_sales 
from orders
where month(order_date)= 4 and year(order_date)=2025;

-- check 10 quantity of low stock 
select name, stock 
from products 
where stock<10;

-- total order from the all user
select u.name ,count(o.id) AS Total_orders
from users u left join orders o on u.id=o.user_id
group by u.name;

-- MONTHLY SALES GROWTH
select  date_format(order_date,'Y%-%M') as month,sum(total_amount) AS monthly_sales
from orders
group by month
order by month;

-- ACTIVE CUSTOMER (PAID ORDER ONLY)
select distinct name ,email
from users u 
join orders o on o.user_id=u.id
join payment p on o.id=p.order_id
where p.status='Paid';


