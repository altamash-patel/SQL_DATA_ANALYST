use coffee_shop;
SELECT
    store_location,
    transaction_id,
    unit_price * transaction_qty AS revenue,
    SUM(unit_price * transaction_qty)
        OVER (PARTITION BY store_location) AS store_revenue
FROM book1;
select transaction_id,store_location ,unit_price*transaction_qty as transac_revenue,sum(unit_price*transaction_qty)over(partition by store_location) as store_revenue from book1;
select transaction_id,unit_price as transac_unitprice ,row_number()over (order by unit_price DESC) from book1;
with cat_rev as(
    select product_category,
    sum(unit_price*transaction_qty) as cat_revenue
    from book1
    GROUP BY product_category
)
select product_category ,cat_revenue ,dense_rank()over (order by cat_revenue DESC) as den_rank from cat_rev;

with tot_rev as(
    select store_location,sum(unit_price*transaction_qty) as store_revenue from book1 GROUP BY store_location
)
select store_location,store_revenue , rank() over (order BY store_revenue DESC) from tot_rev;

WITH category_rev AS (
    SELECT
        store_location,
        product_category,
        SUM(unit_price * transaction_qty) AS category_revenue
    FROM book1
    GROUP BY store_location, product_category
)

SELECT
    store_location,
    product_category,
    category_revenue,
    DENSE_RANK() OVER (
        PARTITION BY store_location
        ORDER BY category_revenue DESC
    ) AS category_rank
FROM category_rev
ORDER BY store_location, category_rank;

#lag,lead 
WITH monthly_revenue AS (
    SELECT
        MONTH(STR_TO_DATE(transaction_date, '%m/%d/%Y')) AS month_number,
        SUM(unit_price * transaction_qty) AS total_revenue
    FROM book1
    GROUP BY MONTH(STR_TO_DATE(transaction_date, '%m/%d/%Y'))
)

SELECT
    month_number,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY month_number
    ) AS previous_month_revenue
FROM monthly_revenue;

select *,lag(unit_price) over ( ) as previous_unitprice from book1;
select *,lead(unit_price) over ( ) as next_unitprice from book1;

select *, first_value(unit_price) over (partition by store_location order by unit_price desc) from book1;
SELECT transaction_date
FROM book1;
WITH monthly_revenue AS (
    SELECT
        MONTH(
            STR_TO_DATE(transaction_date, '%m/%d/%Y')
        ) AS month_number,

        SUM(unit_price * transaction_qty) AS total_revenue

    FROM book1
    GROUP BY MONTH(
        STR_TO_DATE(transaction_date, '%m/%d/%Y')
    )
)
SELECT
    month_number,
    total_revenue,

    LAG(total_revenue) OVER (
        ORDER BY month_number
    ) AS previous_month_revenue

FROM monthly_revenue;
WITH monthly_revenue AS (
    SELECT
        MONTH(
            STR_TO_DATE(transaction_date, '%m/%d/%Y')
        ) AS month_number,

        SUM(unit_price * transaction_qty) AS total_revenue

    FROM book1
    GROUP BY MONTH(
        STR_TO_DATE(transaction_date, '%m/%d/%Y')
    )
),

revenue_comparison AS (
    SELECT
        month_number,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY month_number
        ) AS previous_month_revenue

    FROM monthly_revenue
)

SELECT
    month_number,
    total_revenue,
    previous_month_revenue,

    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_percentage
FROM revenue_comparison;

WITH clean_data AS (
    SELECT
        STR_TO_DATE(TRIM(transaction_date), '%d-%m-%Y') AS transaction_date,
        unit_price,
        transaction_qty
    FROM book1
),

monthly_revenue AS (
    SELECT
        YEAR(transaction_date) AS year_number,
        MONTH(transaction_date) AS month_number,
        SUM(unit_price * transaction_qty) AS total_revenue
    FROM clean_data
    GROUP BY
        YEAR(transaction_date),
        MONTH(transaction_date)
),

revenue_comparison AS (
    SELECT
        year_number,
        month_number,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY year_number, month_number
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    year_number,
    month_number,
    total_revenue,
    previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_percentage
FROM revenue_comparison
ORDER BY year_number, month_number;
   