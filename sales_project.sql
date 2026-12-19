use coffee_shop;
select count(*) from book1;
DESCRIBE book1;
select count(*) from book1 GROUP BY transaction_id HAVING transaction_id;
SELECT
    SUM(transaction_date IS NULL) AS missing_dates,
    SUM(transaction_time IS NULL) AS missing_times,
    SUM(transaction_qty IS NULL) AS missing_quantities,
    SUM(store_location IS NULL) AS missing_stores,
    SUM(unit_price IS NULL) AS missing_prices,
    SUM(product_category IS NULL) AS missing_categories
FROM book1;
select transaction_date,transaction_time from book1;
SELECT MIN(unit_price),max(unit_price),MIN(transaction_qty),max(transaction_qty) from book1;
select unit_price,transaction_qty from book1;

#Exploratory Data ANALYZE
select sum(unit_price*transaction_qty)as Total_revenue from book1;
select count(*) as Total_transaction From book1;
select sum(transaction_qty) as Total_qty_sold from book1;
select sum(unit_price*transaction_qty) / count(*) as avg_tran_value from book1;
select avg(unit_price) as avg_sellingprice from book1;

select store_location,sum(unit_price*transaction_qty)as revenue from book1 group by store_location;
select store_location,count(*)as total_transaction from book1 group by store_location;
select store_location,sum(transaction_qty)as total_qty_sold from book1 group by store_location;
select store_location,sum(unit_price*transaction_qty)as revenue from book1 group by store_location order by revenue desc limit 1;
select store_location,sum(unit_price*transaction_qty)as revenue from book1 group by store_location order by revenue desc;

select product_category,sum(unit_price*transaction_qty)as revenue from book1 group by product_category;
select product_category,sum(transaction_qty)as qty_sold from book1 group by product_category;
select product_category,count(*) as total_transaction from book1 group by product_category;
select product_category,sum(unit_price*transaction_qty)as revenue from book1 group by product_category order by revenue desc limit 3;
select 

select product_type,sum(unit_price*transaction_qty)as revenue from book1 group by product_type;
select product_type,sum(transaction_qty)as qty_sold from book1 group by product_type LIMIT 5;
select product_type,sum(unit_price*transaction_qty)as revenue from book1 group by product_type order by revenue limit 1;
select product_type,sum(transaction_qty)as qty_sold,sum(unit_price*transaction_qty)as revenue from book1 group by product_type order by revenue;