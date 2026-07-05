use mini_project;

select * from customers;

select * from products;

select * from orders;

select * from order_items;

select * from payments;

-- 1. Retrieve customer names and emails for email marketing 

select name, email from customers;

-- 2. View complete product catalog with all available details 

select * from products;

-- 3. List all unique product categories 

select distinct(category) from products;

-- 4. Show all products priced above ₹1,000 

select name, category, price from products where price > 1000;

-- 5. Display products within a mid-range price bracket (₹2,000 to ₹5,000) 

select name, category, price from products where price >= 2000 and price <= 5000;

SELECT name, category, price FROM products WHERE price BETWEEN 2000 AND 5000;

-- 6. Fetch data for specific customer IDs (e.g., from loyalty program list) 

select * from customers where customer_id in (1,2,3,4,5);

-- 7. Identify customers whose names start with the letter ‘A’ 

select * from customers where name like "A%";

-- 8. List electronics products priced under ₹3,000 

select category, price from products where category = "electronics" and price < 3000;

-- 9. Display product names and prices in descending order of price 

select name, price from products order by price desc;

-- 10. Display product names and prices, sorted by price and then by name 

select name, price from products order by price desc, name asc;