use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;

-- 11. Retrieve orders where customer information is missing (possibly due to data migration or deletion) 

select * from customers where customer_id is null;

-- 2. Display customer names and emails using column aliases for frontend readability 

select name as customer_name, email as customer_email from customers;

-- 3. Calculate total value per item ordered by multiplying quantity and item price 

select name, price, stock_quantity, stock_quantity*price as total_value from products;

-- 4. Combine customer name and phone number in a single column 

select concat(name, " - ", phone) as customers from customers;

-- 5. Extract only the date part from order timestamps for date-wise reporting 

select *, date(order_date) as date from orders;

-- 6. List products that do not have any stock left 

select * from products where stock_quantity = 0;