-- ALL Q
use route_mart;
select * from products;
show tables;
-- 1. Display all records from the orders table.
select * from orders;
-- 2. Display only product name, brand and price from the products table.
select product_name,brand,price from products;
-- 3. Display only customer name, city and amount from the orders table.
select customer_name,city,amount from orders;
-- 4. Display product name, category and stock from the products table.
select product_name,category,stock from products;
-- ----------------------------------------------------------------------------------------------------
-- Display products that belong to the Grocery category.
select * from products where category = 'grocery';
-- 2. Find products manufactured by Logitech.
select * from products where brand = 'logitech';
-- 3. Display products with a price greater than ■2,000.
select * from products where price > 2000;
-- 4. Find products with stock less than 100.
select * from products where stock < 100;
-- 5. Display orders placed by customers from Kochi.
select * from orders where city = 'kochi';
-- 6. Find orders where the payment mode is UPI.
select * from orders where payment_mode = 'UPI';
-- 7. Display orders with the status Cancelled.
select * from orders where status = 'Cancelled';
-- 8. Find orders placed after 1st March 2025.
select * from orders where order_date>='2025-03-01';
-- 9. Display products with a rating greater than 4.2.
select * from products where rating >4.2;
-- 10. Find orders where the quantity is greater than 2.
select * from orders where quantity >2;
-- 11. Display products with a price between ■500 and ■2,500.
select * from products where price between 500 and 2500;
-- 12. Find orders placed in January 2025.
select * from orders where order_date <'2025-02-01';
-- 13. Display orders that are neither Cancelled nor Returned.
select * from orders where status not in( 'cancelled', 'returned');

-- --------------------------------------------------------------------------------------

-- 1. Display products from highest price to lowest price.
select * from products order by price desc;
-- 2. Arrange products alphabetically by product name.
select * from products order by product_name asc;
-- 3. Display orders from the oldest to the newest.
select * from orders order by order_date desc;
-- 4. Arrange orders based on amount, highest first.
select * from orders order by amount desc;
-- 5. Display products based on rating, highest first.
select * from products order by rating desc;
-- 6. Arrange customers alphabetically by name.
select * from orders order by customer_name asc;
-- 7. Display products based on stock, lowest first.
select * from products order by stock asc;

-- ------------------------------------------------

-- 1. Display the 3 cheapest products.
select * from products order by price asc limit 3;
-- 2. Display the 5 products with the highest stock.
select * from products order by stock desc limit 5;
-- 3. Display the latest 5 orders.
select * from orders order by order_date desc limit 5;
-- 4. Display the 3 orders with the highest amount.
select * from orders order by amount desc limit 3;
-- 5. Display any 5 records from the orders table.
select * from orders limit 5;
-- 6. Find the 3 products with the lowest ratings.
select * from products order by rating asc limit 3;

-- ---------------------------------------------------------------
-- 1. Find the number of products available under each brand.
select brand,count(product_id) as 'p/b' from products group by brand;
-- 2. Find the average price of products in each category.
select category, avg(price) as 'avg price' from products group by category;
-- 3. Calculate the total stock available under each category.
select category , sum(stock) as 'total stock' from products group by category;
-- 4. Find the highest-priced product in each category.
select category , max(price) from products group by category;
-- 5. Count the number of orders placed from each city.
select city , count(order_id) from orders group by city;
-- 6. Find the total order amount for each payment mode.
select payment_mode , sum(amount) from orders group by payment_mode;
-- 7. Count the number of orders under each status.
-- 8. Find the total quantity ordered in each category.
-- 9. Find the total amount spent by each customer.
-- 10. Find the average order amount for each city.
-- 11. Count the number of products launched in each year.
-- 12. Find the total quantity ordered by each customer.


-- ---------------------------------------------------------------------------------------------------------
-- 1. Find categories having more than 3 products.
SELECT CATEGORY, COUNT(*) AS ' TOTAL PRODUCTS' FROM PRODUCTS GROUP BY CATEGORY HAVING COUNT(*)>3;
-- 2. Find brands having more than 1 products.
SELECT BRAND, COUNT(*) AS 'TOTAL PRODUCTS' FROM PRODUCTS GROUP BY BRAND HAVING COUNT(*)>1;
-- 3. Display cities having more than 3 orders.
SELECT CITY, COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS GROUP BY CITY HAVING COUNT(*)>3;
-- 4. Find payment modes where the total order amount is greater than ■5,000.
SELECT PAYMENT_MODE, SUM(AMOUNT) AS 'TOTAL AMOUNT' FROM ORDERS GROUP BY PAYMENT_MODE HAVING SUM(AMOUNT)>5000;
-- 5. Display categories where the average product rating is greater than 4.2.
SELECT CATEGORY, AVG(RATING) AS 'AVRAGE RATING' FROM PRODUCTS GROUP BY CATEGORY HAVING AVG(RATING)>4.2;
-- 6. Find customers who have placed more than 2 orders.
SELECT CUSTOMER_NAME, COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS GROUP BY CUSTOMER_NAME HAVING COUNT(*)>2;
-- 7. Display cities where the total order amount is greater than ■5,000.
SELECT CITY, SUM(AMOUNT) AS 'TOTAL AMOUNT' FROM ORDERS GROUP BY CITY HAVING SUM(AMOUNT)>5000;
-- 8. Find categories where the total stock is greater than 200.
SELECT CATEGORY, SUM(STOCK) AS'TOTAL STOCK' FROM PRODUCTS GROUP BY CATEGORY HAVING SUM(STOCK)>200;
-- 9. Display customers whose total ordered quantity is greater than 5.
SELECT CUSTOMER_NAME, SUM(QUANTITY) AS 'TOTAL QUANTITY' FROM ORDERS GROUP BY CUSTOMER_NAME HAVING SUM(QUANTITY)>5;

-- 7. Combining WHERE, GROUP BY and HAVING
-- Purpose: First filter individual records, then group the filtered records, and finally filter the groups.
-- Solved example
-- Find cities having more than 2 Delivered orders.
-- SELECT city, COUNT(*) AS total_orders
-- FROM orders
-- WHERE status = 'Delivered'
-- GROUP BY city
-- HAVING COUNT(*) > 2;
-- WHERE – Consider only Delivered orders.
-- GROUP BY – Group the orders city-wise.
-- HAVING – Display cities with more than 2 orders.

-- -------------------------------------------------------------------------------------------------------
-- 1. Find the number of orders placed by each city using only UPI payments.
SELECT CITY,PAYMENT_MODE, COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS WHERE PAYMENT_MODE = 'UPI' GROUP BY CITY;
-- 2. Display cities having more than 2 UPI orders.
SELECT CITY , COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS WHERE PAYMENT_MODE='UPI' GROUP BY CITY HAVING COUNT(*)>2;
-- 3. Find the total order amount for each city, considering only Delivered orders.
SELECT CITY, STATUS,SUM(AMOUNT) AS 'TOTAL AMOUNT' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CITY;
-- 4. Display cities where the total amount of Delivered orders is greater than ■3,000.
SELECT CITY, STATUS,SUM(AMOUNT) AS'TOTAL AMOUNT' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CITY HAVING SUM(AMOUNT)>3000;
-- 5. Find the total quantity ordered in each category, considering only Delivered orders.
SELECT CATEGORY,STATUS, SUM(QUANTITY) AS'TOTAL QUANTITY' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CATEGORY;
-- 6. Display categories where the total Delivered quantity is greater than 5.
SELECT CATEGORY,STATUS, SUM(QUANTITY) AS' TOTAL QUANTITY' FROM ORDERS WHERE STATUS ='DELIVERED' GROUP BY CATEGORY HAVING SUM(QUANTITY)>5;
-- 7. Find the number of orders placed by each customer after 1st March 2025.
SELECT CUSTOMER_NAME, COUNT(*) AS ' TOTAL ORDERS' FROM ORDERS WHERE ORDER_DATE >'2025-03-01' GROUP BY CUSTOMER_NAME;
-- 8. Display customers who have placed more than 1 order after 1st March 2025.
SELECT CUSTOMER_NAME, COUNT(*) AS'TOTAL ORDERS' FROM ORDERS WHERE ORDER_DATE > '2025-03-01' GROUP BY CUSTOMER_NAME HAVING COUNT(*) >1;
-- 9. Find the average order amount for each payment mode, considering only Delivered orders.
SELECT PAYMENT_MODE, AVG(AMOUNT) AS 'AVERAGE AMOUNT' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY PAYMENT_MODE;
-- 10. Display payment modes where the average amount of Delivered orders is greater than ■1,000.
SELECT PAYMENT_MODE, AVG(AMOUNT) AS' AVERAGE AMOUNT' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY PAYMENT_MODE HAVING AVG(AMOUNT)>1000;
-- 11. Find the total quantity ordered by each customer from Kochi.
SELECT CUSTOMER_NAME, SUM(QUANTITY) AS'TOTAL QUANTITY' FROM ORDERS WHERE CITY+'KOCHI' GROUP BY CUSTOMER_NAME;
-- 12. Display customers from Kochi whose total ordered quantity is greater than 3.
SELECT CUSTOMER_NAME, SUM(QUANTITY) AS'TOTAL QUANTITY' FROM ORDERS WHERE CITY+'KOCHI' GROUP BY CUSTOMER_NAME HAVING SUM(QUANTITY)>3;
-- 13. Find the number of orders for each city, excluding Cancelled orders.
SELECT CITY, COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS WHERE STATUS='CANCELLED' GROUP BY CITY ;
-- 14. Display cities having more than 3 orders, excluding Cancelled orders.
SELECT CITY, COUNT(*) AS 'TOTAL ORDERS' FROM ORDERS WHERE STATUS='CANCELLED' GROUP BY CITY HAVING COUNT(*)>3;
-- 15. Find the total order amount for each category, considering only orders placed during January and February 2025.
SELECT CATEGORY, SUM(AMOUNT) AS' TOTAL AMOUNT' FROM ORDERS WHERE ORDER_DATE>'2025-01-01' AND ORDER_DATE<'2025-03-01' GROUP BY CATEGORY;

-- ---------------------------------------------------------------------------------------------------------
-- Purpose: No hints are given. Read each requirement and decide which SQL clauses are needed.
-- 1. Find the 3 most expensive Electronics products.
SELECT * FROM PRODUCTS WHERE CATEGORY= 'ELECTRONICS' ORDER BY PRICE DESC LIMIT 3;
-- 2. Display the 5 latest orders placed by customers from Kochi.
SELECT * FROM ORDERS WHERE CITY='KOCHI' ORDER BY ORDER_DATE DESC LIMIT 5;
-- 3. Find the total quantity ordered by each customer and arrange the results from highest to lowest.
SELECT CUSTOMER_NAME,SUM(QUANTITY) AS'TOTAL QUANTITY' FROM ORDERS GROUP BY CUSTOMER_NAME ORDER BY SUM(QUANTITY) DESC;
-- 4. Display categories having an average product price greater than ■1,000.
SELECT CATEGORY, AVG(PRICE) AS'AVERAGE PRICE' FROM PRODUCTS GROUP BY CATEGORY HAVING AVG(PRICE)>1000;
-- 5. Find the top 3 cities based on the number of orders.
SELECT CITY, COUNT(ORDER_ID) AS'TOTAL ORDERS' FROM ORDERS GROUP BY CITY ORDER BY COUNT(ORDER_ID) DESC LIMIT 3;
-- 6. Display the 3 brands having the highest average product rating.
SELECT BRAND, AVG(RATING) AS'AVERAGE RATING' FROM PRODUCTS GROUP BY BRAND HAVING AVG(RATING) LIMIT 3;
-- 7. Find the total order amount for each city, but display only cities with an amount above ■5,000.
SELECT CITY, SUM(AMOUNT) AS' TOTAL AMOUNT' FROM ORDERS GROUP BY CITY HAVING SUM(AMOUNT)>5000;
-- 8. Find the 5 customers who have spent the highest total amount.
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS'TOTAL AMOUMT' FROM ORDERS GROUP BY CUSTOMER_NAME HAVING SUM(AMOUNT) ORDER BY SUM(AMOUNT) DESC LIMIT 5;
-- 9. Display the number of Delivered orders for each city.
SELECT CITY , COUNT(ORDER_ID) AS' TOTAL DELIVERED ORDERS ' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CITY ;
-- 10. Find the categories with more than 2 Delivered orders.
SELECT CATEGORY, COUNT(ORDER_ID) AS 'TOTAL ORDERS' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CATEGORY HAVING COUNT(ORDER_ID) >2;
-- 11. Display the 3 products with the lowest ratings.
SELECT PRODUCT_NAME, MIN(RATING) FROM PRODUCTS GROUP BY PRODUCT_NAME ORDER  BY MIN(RATING) ASC LIMIT 3;
-- 12. Find customers whose total ordered quantity is greater than 5.
SELECT CUSTOMER_NAME , SUM(QUANTITY) AS'TOTAL ORDERED QUANTITY' FROM ORDERS GROUP BY CUSTOMER_NAME HAVING SUM(QUANTITY)>5;
-- 13. Display the monthly total order amount, arranged from highest to lowest.
SELECT MONTH(ORDER_DATE) AS 'ORDER MONTH', SUM(AMOUNT) AS'TOTAL ORDER AMOUNT' FROM ORDERS GROUP BY MONTH(ORDER_DATE) ORDER BY SUM(AMOUNT)DESC;
-- 14. Find the city with the highest number of Cancelled orders.
SELECT CITY, COUNT(ORDER_ID) AS 'TOTAL CANCELLED ORDERS' FROM ORDERS WHERE STATUS='CANCELLED' GROUP BY CITY ORDER BY COUNT(ORDER_ID) DESC LIMIT 1 ;
-- 15. Display the top 3 categories based on total quantity ordered.
SELECT CATEGORY, SUM(QUANTITY) AS' TOTAL QUANTITY ORDERED' FROM ORDERS GROUP BY CATEGORY ORDER BY SUM(QUANTITY) DESC LIMIT 3;
-- 16. Find the top 3 customers based on their total spending on UPI orders.
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS'TOTAL SPEND' FROM ORDERS WHERE PAYMENT_MODE= 'UPI' GROUP BY CUSTOMER_NAME ORDER BY SUM(AMOUNT) DESC LIMIT 3;
-- 17. Display cities having more than 2 orders with an amount greater than ■1,000.
SELECT CITY, COUNT(ORDER_ID) AS 'TOTAL ORDERS' FROM ORDERS WHERE AMOUNT>1000 GROUP BY CITY HAVING COUNT(ORDER_ID)>2; 
-- 18. Find categories with an average order amount greater than ■2,000, considering only Delivered orders.
SELECT CATEGORY, AVG(AMOUNT) AS'AVERAGE ORDER AMOUNT' FROM ORDERS WHERE STATUS='DELIVERED' GROUP BY CATEGORY HAVING AVG(AMOUNT)>2000;
-- 19. Display the 3 customers with the highest total spending, excluding Cancelled orders.
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS'TOTAL SPEND' FROM ORDERS WHERE STATUS<>'CANCELLED' GROUP BY CUSTOMER_NAME ORDER BY SUM(AMOUNT) DESC LIMIT 3;
-- 20. Find payment modes having more than 2 orders placed in January 2025.
SELECT PAYMENT_MODE, COUNT(ORDER_ID) FROM ORDERS WHERE ORDER_DATE BETWEEN '2025-01-01' AND '2025-01-31' GROUP BY PAYMENT_MODE HAVING COUNT(ORDER_ID)>2;
