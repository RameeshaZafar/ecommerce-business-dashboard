-- This script joins multiple tables to create a unified dataset
-- for analysis and dashboarding.
-- Tables Used:
-- orders
-- customers
-- products
-- order_items
-- order_payments
-- Output:
-- Combined dataset (VIEW) for business analysis

use ecommerce_db;

select * from orders o join customers c on o.customer_id=c.customer_id;
select * from orders o join order_items oi on o.order_id=oi.order_id;

-- inner join
SELECT *
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN order_payments op ON o.order_id = op.order_id;

SELECT *
FROM orders o
LEFT JOIN customers c 
    ON o.customer_id = c.customer_id
LEFT JOIN order_items oi 
    ON o.order_id = oi.order_id
LEFT JOIN products p 
    ON oi.product_id = p.product_id
LEFT JOIN order_payments op 
    ON o.order_id = op.order_id;
    
    CREATE VIEW combined_data AS
SELECT 
    o.order_id,
    o.customer_id,
    c.customer_city,
    c.customer_state,
    p.product_category_name,
    oi.price,
    op.payment_value,
    o.order_purchase_timestamp
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN order_payments op ON o.order_id = op.order_id;


SELECT * FROM combined_data LIMIT 10;

drop view combined_data;

CREATE or replace view combined_data AS
SELECT 
    o.order_id,
    o.customer_id,
    c.customer_city,
    c.customer_state,
    p.product_category_name,
    oi.price,
    op.payment_value,
    o.order_purchase_timestamp
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN order_payments op ON o.order_id = op.order_id;