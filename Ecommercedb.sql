CREATE DATABASE ECommerceDB;
USE ECommerceDB;

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    sale_amount DECIMAL(10,2) CHECK (sale_amount > 0),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Product (product_id, product_name, price) VALUES
(1, 'Laptop', 85000.00),
(2, 'Smartphone', 45000.00),
(3, 'Headphones', 5000.00),
(4, 'Keyboard', 1200.00),
(5, 'Mouse', 800.00),
(6, 'Monitor', 15000.00),
(7, 'Webcam', 3500.00);

INSERT INTO Sales (sale_id, product_id, quantity, sale_amount) VALUES
(1, 1, 2, 170000.00),
(2, 2, 3, 135000.00),
(3, 3, 5, 25000.00),
(4, 4, 10, 12000.00),
(5, 5, 15, 12000.00),
(6, 6, 2, 30000.00),
(7, 7, 4, 14000.00);

select * from product;
select * from sales;

select distinct product_name from product;

select product_name Product_Name from product;

select distinct product_id from sales;

select price Product_Price from product;

select product_name, price from product
where price>=10000.00;

select product_name, price from product
where price<5000.00;

select * from sales
where quantity = 2;

select product_name, price from product
where price>=15000.00;

select * from sales
where quantity <> 5;

select product_name, price, price*1.1 as net_amount from product;

select sale_id, sale_amount, sale_amount+500 total_Sale_Amount from sales;

select product_name, price from product
where price>5000.00 and price<50000.00;

select * from sales
where quantity = 2 or quantity = 4;

select product_name, price from product
where price<20000.00;

select * from sales
where product_id is null;

select product_name, price from product
where price is not null;

select product_name, product_id from product
where product_id in(1,3,5);

select product_name, product_id from product
where product_id not in(2,4,6);

select product_name, price from product
where price between 1000.00 and 20000.00;

select product_name, price from product
where price not between 5000.00 and 50000.00;

select product_name from product
where product_name like 'M%';

select product_name from product
where product_name like '%E';

select product_name from product
where product_name like '%phone%';

select product_name from product
where product_name not like 'S%';

select product_name, price from product
where product_name like 'M%' and price between 1000.00 and 20000.00;

select * from sales
where quantity between 2 and 10;

select product_name, product_id, price from product
where product_id in(1,2,3) and price > 5000.00;

select distinct quantity from sales;

/* Question 1: ORDER BY & LIMIT
Scenario:
Management wants to see the top 3 highest-priced products in the e-commerce system.
Task:
•    Write a SQL query to display the top 3 most expensive products.
•    Sort by price in descending order.
•    Use a LIMIT clause (or equivalent in SQL Server: TOP) to restrict to 3 products.
Expected Output:
Top 3 products with their product_id, product_name, and price.
*/

select product_id,product_name,price from product
order by price desc
limit 3;

/*Question 2: Aggregate Functions
Scenario:
Management wants summary statistics of the sales data.
Task:
•    Write SQL queries using aggregate functions on the Sales table:
o    COUNT() → total number of sales records
o    SUM() → total sales amount
o    AVG() → average sale amount
o    MAX() → highest sale amount
o    MIN() → lowest sale amount
Expected Output:
Aggregated results showing total sales, average sale amount, highest and lowest sale amounts.
*/

select 
	count(sale_amount) as count_sales,
	sum(sale_amount) as total_sales,
    avg(sale_amount) avg_sales,
    min(sale_amount) lowest_sales,
    max(sale_amount) highest_sales
from sales;

/*Question 3: GROUP BY & HAVING
Scenario:
Management wants to know which products have total sales amount greater than ₹100.
Task:
•    Use GROUP BY on product_id (or product_name) to calculate total sales per product.
•    Use HAVING to filter products with total sales > 100.
Expected Output:
List of products with product_id, product_name, and total sales amount greater than ₹100.
*/

select product_id, sum(sale_amount) from sales
group by product_id
having sum(sale_amount)>100;

select product_id, product_name, sum(price) from product
group by product_id
having sum(price)>100;

/*Question 4: Window Functions
Scenario:
Management wants a ranking of products based on their prices.
Task:
•    Write a SQL query using a Window Function (RANK() or DENSE_RANK()) to rank products.
•    Rank products from highest to lowest price.
Expected Output:
Each product with product_id, product_name, price, and rank according to price.
*/

select product_id, product_name, price, 
rank() over (order by price desc) as ranks from product;


use ecommercedb;

-- inner join

select * from product as p
inner join sales as s
on p.product_id=s.product_id;

INSERT INTO Product (product_id, product_name, price) VALUES
(8,'mobilephone',2500.00),
(9,'mousepad',200.00);

-- left join

select * from product as p
left join sales as s
on p.product_id=s.product_id;

-- right join

select * from product as p
right join sales as s
on p.product_id=s.product_id;

-- cross join

select * from product
cross join sales;

use ecommercedb;

select p.*, quantity,sale_amount
from product as p
left join sales as s on p.product_id=s.product_id
where sale_amount > 20000.00;













