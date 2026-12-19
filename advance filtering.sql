use coffee_shop;
select product_category from book1 where product_category like "c%";
select DISTINCT product_category from book1;
select product_detail FROM book1;
select product_category from book1 where product_category like "%y" LIMIT 3;
select transaction_id from book1 where product_detail like "%chocolate%" limit 3;
SELECT * FROM book1 WHERE product_detail LIKE '_ur%';
SELECT * FROM book1 WHERE store_location IN ('Astoria', 'Lower Manhattan');
SELECT * FROM book1 WHERE store_location NOT IN ('Astoria','Lower Manhattan');
SELECT * FROM book1 WHERE unit_price BETWEEN 20 AND 30;
SELECT * FROM book1 WHERE unit_price NOT BETWEEN 20 AND 30;
SELECT * FROM book1 WHERE product_detail IS NULL;
select count(transaction_id) from book1 where product_detail is NULL; #identity thee missing value
SELECT count(transaction_id) FROM book1 WHERE product_detail IS NOT NULL;  #identify the not missing value
SELECT * FROM book1 WHERE store_location IN ('Astoria', 'Hell''s Kitchen') AND unit_price > 25;
SELECT count(transaction_id) FROM book1 WHERE product_detail LIKE '%chocolate%' AND unit_price > 3;
select product_Category ,sum(transaction_qty) from book1 where unit_price BETWEEN 10 and  30 GROUP BY product_category;
select * from book1 LIMIT 5;
select transaction_id,unit_price ,case when unit_price<20 then "low price" when unit_price>=20 then "medium price" else  "high price" end as price_category from book1;
SELECT
    transaction_id,
    transaction_qty,
    CASE
        WHEN transaction_qty = 1 THEN 'Single Item'
        WHEN transaction_qty BETWEEN 2 AND 3 THEN 'Small Purchase'
        WHEN transaction_qty > 3 THEN 'Bulk Purchase'
        ELSE 'Other'
    END AS purchase_type
FROM book1;
SELECT
    CASE
        WHEN unit_price < 20 THEN 'Low Price'
        WHEN unit_price <= 30 THEN 'Medium Price'
        ELSE 'High Price'
    END AS price_category,
    SUM(unit_price * transaction_qty) AS total_revenue
FROM book1
GROUP BY
    CASE
        WHEN unit_price < 20 THEN 'Low Price'
        WHEN unit_price <= 30 THEN 'Medium Price'
        ELSE 'High Price'
    END;

select sum(case when unit_price<20   
  then unit_price * transaction_qty else 0 end) as low_price,
  sum(case when unit_price BETWEEN 20 and 30 then unit_price *transaction_qty else 0 end) as medium_price,
  sum(case when unit_price >30 then unit_price *transaction_qty else 0 end) as Higher_price from book1;

select count(case when transaction_qty=5   
  then transaction_id  end) as single_product,
  count(case when transaction_qty BETWEEN 6 and 15 then transaction_id  end) as medium_price,
  count(case when transaction_qty>15 then transaction_id end) as Higher_price from book1;
 SELECT
    store_location,

    SUM(CASE
        WHEN unit_price < 20
        THEN unit_price * transaction_qty
        ELSE 0
    END) AS low_price_revenue,

    SUM(CASE
        WHEN unit_price >= 20
        THEN unit_price * transaction_qty
        ELSE 0
    END) AS high_price_revenue

FROM book1
GROUP BY store_location;
select transaction_id,unit_price ,case when unit_price<20 then "low" when unit_price between 20 and 30 then "Medium " else "High" end as price_category from book1;
select sum(case when unit_price<20 then unit_price * transaction_qty else 0 end) as low_revenue,sum(case when unit_price between 20 and 30  then unit_price * transaction_qty else 0 end) as medium_revenue,sum(case when unit_price>30 then unit_price * transaction_qty else 0 end) as High_revenue from book1;
select count(transaction_id)from book1 where transaction_qty>3;
select store_location,sum(case when unit_price<20 then unit_price*transaction_qty else 0 end ) as "Low_revenue",sum(case when unit_price>=20 then unit_price*transaction_qty else 0 end ) as "High_revenue" from book1 group by store_location;