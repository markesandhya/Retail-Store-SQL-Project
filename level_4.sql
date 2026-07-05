use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;


-- 1. Retrieve order details along with the customer name (INNER JOIN) 

select c.name, o.*
from customers c
inner join orders o
on c.customer_id = o.customer_id;


-- 2. Get list of products that have been sold (INNER JOIN with order_items) 

select distinct p.name 
from products p
inner join order_items oi
on p.product_id = oi.product_id; 


-- 3. List all orders with their payment method (INNER JOIN) 

select o.order_id, p.method
from orders o
inner join payments p
on o.order_id = p.order_id;


-- 4. Get list of customers and their orders (LEFT JOIN) 

select c.name, o.order_id
from customers c
left join orders o
on c.customer_id = o.customer_id;


-- 5. List all products along with order item quantity (LEFT JOIN) 

select p.name, sum(oi.quantity) as total_quantity
from products p  
left join order_items oi
on p.product_id = oi.product_id
group by name;


-- -- 6. List all payments including those with no matching orders (RIGHT JOIN) 

select p.*, o.order_id
from payments p
right join orders o 
on p.order_id = o.order_id;


-- -- 7. Combine data from three tables: customer, order, and payment 

select c.*, o.*, p.*
from customers c
join orders o
on c.customer_id = o.customer_id
join payments p
on o.order_id = p.order_id;