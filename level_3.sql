use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;

-- 1. Count the total number of orders placed 

select count(order_id) as total_orders from orders;

-- 2. Calculate the total revenue collected from all orders 

select sum(total_amount) as total_amount from orders;

-- 3. Calculate the average order value 

select avg(total_amount) avg_total_amount from orders;

-- 4. Count the number of customers who have placed at least one order 

select customer_id, count(order_id) As total_orders from orders group by customer_id having total_orders >= 1;

-- 5. Find the number of orders placed by each customer 

select customer_id, count(order_id) as total_orders from orders group by customer_id;

-- 6. Find total sales amount made by each customer 

select customer_id, sum(total_amount) as total_amount from orders group by customer_id;

-- 7. List the number of products sold per category 

select category, count(product_id)  as product_count from products group by category;

-- 8. Find the average item price per category 

select category, avg(price) as avg_price from products group by category;
 
-- 9. Show number of orders placed per day 

select date(order_date) as date, count(order_id) as count_of_orders from orders group by date;

-- 10. List total payments received per payment method 

select method, sum(amount_paid) as total_amount from payments group by method; 