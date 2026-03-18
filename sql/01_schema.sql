create database if not exists ecommerce_db;
use ecommerce_db;

create table orders(
 order_id varchar(50) primary key,
 customer_id varchar(50),
 order_status varchar(50),
 order_purchase_timestamp varchar(50),
 order_approved_at	varchar(50),
 order_delivered_carrier_date varchar(50),
 order_delivered_customer_date varchar(50),
 order_estimated_delivery_date varchar(50));

create table customers(
customer_id varchar(50) primary key,
customer_unique_id varchar(50),
customer_zip_code_prefix int,
customer_city varchar(100),
customer_state varchar(50));

create table products(
product_id varchar(50) primary key,
product_category_name varchar(100),
product_name_length int,
product_description_length int,
product_photos_qty int,
product_weight_g int,
product_length_cm int,
product_height_cm int,
product_width_cm int);

 create table order_items(
 order_id varchar(50),
 order_item_id int,
 product_id varchar(50),
 seller_id varchar(50),
 shipping_limit_date varchar(50),
 price DECIMAL(10,2),
freight_value DECIMAL(10,2),
 PRIMARY KEY (order_id, order_item_id));

create table order_payments(
order_id varchar(50),
payment_sequential int,
payment_type varchar(50),
payment_installments int,
payment_value DECIMAL(10,2),
PRIMARY KEY (order_id, payment_sequential));



LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@order_id, @customer_id, @order_status, @purchase, @approved, @carrier, @delivered, @estimated)
SET
order_id = @order_id,
customer_id = @customer_id,
order_status = @order_status,
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@delivered, ''),
order_estimated_delivery_date = NULLIF(@estimated, '');
SELECT COUNT(*) FROM orders;



LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state);
SELECT COUNT(*) FROM customers;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@product_id, @category, @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET
product_id = @product_id,
product_category_name = NULLIF(@category, ''),
product_name_lenght = NULLIF(@name_len, ''),
product_description_lenght = NULLIF(@desc_len, ''),
product_photos_qty = NULLIF(@photos, ''),
product_weight_g = NULLIF(@weight, ''),
product_length_cm = NULLIF(@length, ''),
product_height_cm = NULLIF(@height, ''),
product_width_cm = NULLIF(@width, '');

ALTER TABLE products 
CHANGE product_name_length  product_name_lenght INT;

ALTER TABLE products 
CHANGE product_description_lenght product_description_lenght INT;
SELECT COUNT(*) FROM products;



LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@order_id, @item_id, @product_id, @seller_id, @shipping_date, @price, @freight)
SET
order_id = @order_id,
order_item_id = @item_id,
product_id = @product_id,
seller_id = @seller_id,
shipping_limit_date = NULLIF(@shipping_date, ''),
price = @price,
freight_value = @freight;

SELECT COUNT(*) FROM order_items;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@order_id, @seq, @type, @installments, @value)
SET
order_id = @order_id,
payment_sequential = @seq,
payment_type = @type,
payment_installments = @installments,
payment_value = @value;

select * from order_payments limit 10;