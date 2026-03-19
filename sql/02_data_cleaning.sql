-- Data Cleaning Steps:
-- 1. Identified missing values
-- 2. Standardized text fields
-- 3. Converted date formats
-- 4. Checked duplicates
-- 5. Ensured data consistency

use ecommerce_db;
select product_length_cm from products where product_length_cm  is null;
select customer_id ,order_status from orders where order_status is null;
select order_delivered_carrier_date from orders where order_delivered_carrier_date is null; -- null
select order_delivered_customer_date from orders where order_delivered_customer_date is null; -- null
select order_approved_at from orders where order_approved_at is null; -- null
select customer_id ,order_estimated_delivery_date from orders where order_estimated_delivery_date is null;
delete from orders where order_id is null;


update orders set order_delivered_customer_date=now(), order_delivered_carrier_date=now(), order_approved_at=now()
 where order_delivered_customer_date is null or order_delivered_carrier_date is null or order_approved_at is null;


SELECT 
    order_id, customer_id,
    COUNT(*)
FROM orders
GROUP BY order_id, customer_id
HAVING COUNT(*) > 1;

select customer_unique_id from customers where customer_unique_id is null;
select customer_zip_code_prefix from customers where customer_zip_code_prefix is null;
select customer_state from customers where customer_state is null;

SELECT 
     customer_id, customer_unique_id,
    COUNT(*)
FROM customers
GROUP BY customer_id, customer_unique_id
HAVING COUNT(*) > 1;

select product_category_name from products where product_category_name is null; -- null
select * from products where
product_name_lenght is null or -- null
product_description_lenght is null or   -- null
product_photos_qty is null or  -- null
product_weight_g is null or  -- null
product_length_cm is null or   -- null
product_height_cm is null or   -- null
product_width_cm is null;    -- null
delete from products where product_id is null;

SELECT 
    product_id,
    COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

delete from products where product_id is null;
UPDATE products
SET product_category_name = 'unknown'
WHERE product_category_name IS NULL;

UPDATE products
SET product_name_lenght = LENGTH(product_category_name)
WHERE product_name_lenght IS NULL;

SET @avg_desc = (
    SELECT AVG(product_description_lenght) FROM products
);

UPDATE products
SET product_description_lenght = @avg_desc
WHERE product_description_lenght IS NULL;

UPDATE products
SET product_photos_qty = 1
WHERE product_photos_qty IS NULL;
 
 

SET @avg_length = (SELECT AVG(product_length_cm) FROM products);

UPDATE products
SET product_length_cm = @avg_length
WHERE product_length_cm IS NULL;

SET @avg_weight = (SELECT AVG(product_weight_g) FROM products);

UPDATE products
SET product_weight_g = @avg_weight
WHERE product_weight_g IS NULL;

SET @avg_height = (SELECT AVG(product_height_cm) FROM products);

UPDATE products
SET product_height_cm = @avg_height
WHERE product_height_cm IS NULL;

SET @avg_width = (SELECT AVG(product_width_cm) FROM products);

UPDATE products
SET product_width_cm = @avg_width
WHERE product_width_cm IS NULL;



select * from order_items where
order_id is null or 
order_item_id is null or   
product_id is null or  
seller_id is null or  
shipping_limit_date is null or   
price is null or   
freight_value is null;    

SELECT 
    order_id, product_id, seller_id,
    COUNT(*)
FROM order_items
GROUP BY order_id, product_id, seller_id
HAVING COUNT(*) > 1;


DELETE t1
FROM order_items t1
JOIN order_items t2
ON t1.order_id = t2.order_id
AND t1.product_id = t2.product_id
AND t1.seller_id = t2.seller_id
AND t1.order_item_id > t2.order_item_id;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM order_items
WHERE 
    order_id IS NULL OR
    order_item_id IS NULL OR
    product_id IS NULL OR
    seller_id IS NULL;




select * from order_payments where
order_id is null or 
payment_sequential is null or   
payment_type is null or  
payment_installments is null or  
payment_value is null;  


SELECT 
    order_id, payment_sequential,
    COUNT(*)
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;




UPDATE orders
SET order_approved_at = STR_TO_DATE(order_approved_at, '%Y-%m-%d %H:%i:%s')
WHERE order_approved_at IS NOT NULL;

ALTER TABLE orders
MODIFY order_approved_at DATETIME;

UPDATE orders
SET order_delivered_carrier_date = STR_TO_DATE(order_delivered_carrier_date, '%Y-%m-%d %H:%i:%s')
WHERE order_delivered_carrier_date IS NOT NULL;

ALTER TABLE orders
MODIFY order_delivered_carrier_date DATETIME;

UPDATE orders
SET order_delivered_customer_date = STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
WHERE order_delivered_customer_date IS NOT NULL;

ALTER TABLE orders
MODIFY order_delivered_customer_date DATETIME;

UPDATE orders
SET order_estimated_delivery_date = STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
WHERE order_delivered_carrier_date IS NOT NULL;

ALTER TABLE orders
MODIFY order_estimated_delivery_date DATETIME;

UPDATE orders
SET order_purchase_timestamp = STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
WHERE order_purchase_timestamp IS NOT NULL;

ALTER TABLE orders
MODIFY order_purchase_timestamp DATETIME;

describe orders;

UPDATE order_items
SET shipping_limit_date = STR_TO_DATE(shipping_limit_date, '%Y-%m-%d %H:%i:%s')
WHERE shipping_limit_date IS NOT NULL;

ALTER TABLE order_items
MODIFY shipping_limit_date DATETIME;
describe order_items;


SELECT DISTINCT customer_city FROM customers;




-- Convert to lowercase (or uppercase)
UPDATE customers
SET customer_city = LOWER(customer_city);
SELECT DISTINCT customer_city
FROM customers
LIMIT 20;
UPDATE customers
SET customer_city = TRIM(customer_city);
