use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;


-- 1. List all customers who have either placed an order or written a product review 

select customer_id from orders
union
select customer_id from product_reviews;


-- 2. List all customers who have placed an order as well as reviewed a product [intersect not 
-- supported] 

select distinct customer_id from orders
where customer_id in 
(select customer_id from product_reviews);

