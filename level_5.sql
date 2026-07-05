use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;

-- 1. List all products priced above the average product price 

select * from products where price > 
(select avg(price) from products);

-- 2. Find customers who have placed at least one order 

select * from customers where customer_id in (select customer_id from orders);

 
-- 3. Show orders whose total amount is above the average for that customer 
select * from 
(select*, avg(total_amount) over(partition by customer_id) as avg_amount from orders) t
where total_amount > avg_amount;

-- 4. Display customers who haven’t placed any orders 

select * from customers where customer_id not in 
(select customer_id from orders);

-- 5. Show products that were never ordered 

select * from products where product_id not in 
(select product_id from order_items);

-- 6. Show highest value order per customer 

select customer_id, max(total_amount) as total_amount  from orders group by customer_id;            

-- 7. Highest Order Per Customer (Including Names) 

select c.name, max(total_amount) as total_amount
from customers c
join orders o
on c.customer_id = o.customer_id
group by name;
