use coffee_shop;
select * from book1 where unit_price>(select AVG(unit_price) from book1);
select transaction_id,unit_price from book1 where (select AVG(transaction_qty) from book1);
select * from book1 where unit_price*transaction_qty >(select AVG(unit_price*transaction_qty) as avg_revenue from book1);
SELECT
    b1.transaction_id,
    b1.store_location,
    b1.unit_price * b1.transaction_qty AS revenue
FROM book1 b1
WHERE b1.unit_price * b1.transaction_qty > (
    SELECT AVG(b2.unit_price * b2.transaction_qty)
    FROM book1 b2
    WHERE b2.store_location = b1.store_location
);
create table customers(customer_id int PRIMARY KEY,customer_name varchar(50));
insert into customers VALUES(101,"rahul"),(102,"rohit"),(103,"nikku");
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);
INSERT INTO orders
VALUES
(501, 101, 500),
(502, 102, 800),
(503, 101, 300);
SELECT * FROM customers;
SELECT * FROM orders;
select customers.customer_name,orders.order_id,orders.amount from orders inner join customers on  orders.customer_id=customers.customer_id;
select customers.customer_name,orders.order_id,orders.amount from customers left join orders on customers.customer_id=orders.customer_id; 
select customers.customer_name,orders.order_id,orders.amount from customers right join orders on customers.customer_id=orders.order_id;
SELECT
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
UNION
SELECT
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;
SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;
SELECT
    customers.customer_id,
    customers.customer_name,
    SUM(orders.amount) AS total_amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY
    customers.customer_id,
    customers.customer_name;
select product_category as product_name from book1 union select product_type from book1;
select product_category as combined_list from book1 UNION all SELECT product_type from book1;
select product_category as product_name from book1 union select product_type from book1 order BY product_name asc;
SELECT COUNT(*)
FROM (
    SELECT product_category AS product_name
    FROM book1

    UNION

    SELECT product_type
    FROM book1
) AS combined_products;
with category_revenue as (
    select product_Category,sum(unit_price*transaction_qty) from book1 GROUP BY product_category
)
SELECT * from category_revenue;
WITH category_revenue AS (
    SELECT
        product_category,
        SUM(unit_price * transaction_qty) AS total_revenue
    FROM book1
    GROUP BY product_category
)

SELECT *
FROM category_revenue
WHERE total_revenue > 100000;
with total_revenue as (
    select store_location,sum(unit_price*transaction_qty) as store_revenue from book1 GROUP BY store_location ORDER BY store_revenue DESC 
)
SELECT * from total_revenue LIMIT 2;

WITH store_t_revenue AS (
    SELECT
        store_location,
        SUM(unit_price * transaction_qty) AS store_revenue
    FROM book1
    GROUP BY store_location
),

total_transac AS (
    SELECT
        store_location,
        COUNT(*) AS store_transac
    FROM book1
    GROUP BY store_location
)

SELECT
    sr.store_location,
    sr.store_revenue,
    st.store_transac
FROM store_t_revenue sr
INNER JOIN total_transac st
ON sr.store_location = st.store_location;

WITH cate_avg AS (
    SELECT
        product_category,
        AVG(unit_price * transaction_qty) AS avg_catrev
    FROM book1
    GROUP BY product_category
),

total_avg AS (
    SELECT
        AVG(unit_price * transaction_qty) AS overall_avg
    FROM book1
)

SELECT
    ca.product_category,
    ca.avg_catrev,
    ta.overall_avg
FROM cate_avg ca
CROSS JOIN total_avg ta
WHERE ca.avg_catrev > ta.overall_avg;