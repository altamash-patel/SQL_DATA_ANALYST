use coffee_shop;

CREATE VIEW category_revenue as (
    select product_Category,sum(unit_price*transaction_qty)as category_revenue from book1 GROUP BY product_category
);
select *  from category_revenue;
select * from category_revenue where category_revenue>100000;
select * from category_revenue order by category_revenue desc;
create VIEW store_revenues as(
    select store_location,sum(unit_price*transaction_qty) as store_rev from book1 GROUP BY store_location
);
select * from store_revenues;
select * from store_revenues where store_rev>200000;
CREATE VIEW monthly_revenues as(
    select transaction_date,Year(str_to_date(trim(transaction_date),"%d-%m-%Y")) as YEAR ,month(str_to_date(trim(transaction_date),"%d-%m-%Y")) as monthly,sum(unit_price*transaction_qty) as Month_revenue from book1 GROUP BY monthly
);
select * from Monthly_revenues; 
select Year(str_to_date(trim(transaction_date),"%d-%m-%Y"))as YEAR from book1;
select Month(str_to_date(trim(transaction_date),"%d-%m-%y"))as MONTH from book1;
DROP VIEW monthly_revenues;
create VIEW  prod_revenue as(
    with product_rev as(
        select product_category,sum(unit_price*transaction_qty) as product_revenue from book1 GROUP by product_category 
    )
    SELECT product_category,product_revenue FROM product_rev order by product_revenue DESC
);
select * from prod_revenue;
CREATE VIEW monthly_revenues AS
SELECT
    YEAR(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')) AS year_number,
    MONTH(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')) AS month_number,
    SUM(unit_price * transaction_qty) AS monthly_revenue
FROM book1
GROUP BY
    YEAR(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')),
    MONTH(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y'));

select * from monthly_revenues;
SELECT *
FROM monthly_revenues
ORDER BY year_number, month_number;