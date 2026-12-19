use coffee_shop;
#Problem 1: Identify the top 3 product categories by revenue
select product_category,sum(unit_price*transaction_qty) as total_revenue from book1 GROUP BY product_category order BY total_revenue DESC LIMIT 3;
#Problem 2: Calculate each store's percentage contribution to total revenue
with store_revenue as(
    select store_location,sum(unit_price*transaction_qty) as revenue FROM book1 GROUP BY store_location
)
SELECT store_location,revenue ,round(revenue/SUM(revenue) over()*100,2)as revenue_percentage from store_revenue;
#Problem 3: Rank product categories within each store
with category_revenue as(
    select store_location,product_category,sum(unit_price*transaction_qty)as revenue from book1 GROUP BY store_location,product_Category
)
select store_location,product_category,revenue,DENSE_RANK()  over(partition by store_location order by revenue desc ) as category_rank from category_revenue;

#Problem 4: Calculate month-over-month revenue growth
WITH monthly_sales AS (
    SELECT
        YEAR(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')) AS sales_year,
        MONTH(STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')) AS sales_month,
        SUM(unit_price * transaction_qty) AS revenue
    FROM book1
    GROUP BY sales_year, sales_month
),
comparison AS (
    SELECT
        sales_year,
        sales_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY sales_year, sales_month
        ) AS previous_revenue
    FROM monthly_sales
)
SELECT
    sales_year,
    sales_month,
    revenue,
    previous_revenue,
    ROUND(
        (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0) * 100, 2
    ) AS growth_percentage
FROM comparison
ORDER BY sales_year, sales_month;

#Find the top 5 product types based on total quantity sold.
with top_product as(
    select product_type,sum(transaction_qty) as qty_sold from book1 GROUP BY product_type
)
select product_type,qty_sold,dense_rank() over(order by qty_sold desc) from top_product LIMIT 5;

#Weekday vs Weekend Performance
SELECT
    CASE
        WHEN DAYOFWEEK(
            STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y')
        ) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    SUM(unit_price * transaction_qty) AS total_revenue,

    COUNT(*) AS total_transactions,

    ROUND(
        SUM(unit_price * transaction_qty) / COUNT(*), 2
    ) AS average_transaction_value

FROM book1

GROUP BY day_type
ORDER BY total_revenue DESC;

#Transactions Above Their Store Average


WITH transaction_data AS (
    SELECT
        transaction_id,
        store_location,
        unit_price * transaction_qty AS transaction_revenue
    FROM book1
),

store_average AS (
    SELECT
        transaction_id,
        store_location,
        transaction_revenue,

        AVG(transaction_revenue) OVER (
            PARTITION BY store_location
        ) AS store_avg_revenue

    FROM transaction_data
)

SELECT
    transaction_id,
    store_location,
    transaction_revenue,
    ROUND(store_avg_revenue, 2) AS store_average_revenue

FROM store_average

WHERE transaction_revenue > store_avg_revenue;