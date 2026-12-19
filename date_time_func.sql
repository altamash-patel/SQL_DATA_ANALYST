use coffee_shop;
select transaction_date,str_to_date(trim(transaction_date),"%d-%m-%Y") as con_date from book1 LIMIT 5;
select transaction_date,year(str_to_date(trim(transaction_date),"%d-%m-%y"))as YEAR,month(str_to_date(trim(transaction_date),"%d-%m-%Y"))as MONTH,
day(str_to_date(trim(transaction_date),"%d-%m-%Y"))as DAY from book1 ;
select transaction_date,monthname(str_to_date(trim(transaction_date),"%d-%m-%y")) as MONTHNAME,dayname(str_to_date(trim(transaction_date),"%d-%m-%y")) as DAY_NAME,last_day(str_to_date(trim(transaction_date),"%d-%m-%y")) as LAst_day from book1;
select transaction_date,date_format(str_to_date(trim(transaction_Date),"%d-%m-%y"),'%D-%M-%Y') as Formated_date from book1;
SELECT DATEDIFF('2023-06-30', '2023-01-01');
SELECT TIMESTAMPDIFF(
    MONTH,   #provide the difference of month as unit (asn further unit could be day,year,hour,minute)
    '2023-01-01',
    '2023-06-30'
);
SELECT
    transaction_time,
    HOUR(STR_TO_DATE(trim(transaction_time), '%H.%i.%s')) AS transaction_hour,
    MINUTE(STR_TO_DATE(trim(transaction_time), '%H.%i.%s')) AS transaction_minute
FROM book1;
select CURTIME();
select CURDATE();
select now();

SELECT
    DAYNAME(
        STR_TO_DATE(transaction_date, '%d-%m-%Y')
    ) AS weekday,

    SUM(unit_price * transaction_qty) AS total_revenue

FROM book1

GROUP BY weekday

ORDER BY total_revenue DESC;

select *,monthname(str_to_date(trim(transaction_date),"%d-%m-%y")) as MONTH_NAME from book1;
select dayname(str_to_date(trim(transaction_date),"%d-%m-%y")) as weekday,sum(unit_price*transaction_qty)as total_revenue from book1 GROUP BY weekday ORDER BY total_revenue DESC;
SELECT
    HOUR(STR_TO_DATE(transaction_time, '%H.%i.%s')) AS transaction_hour,
    SUM(unit_price * transaction_qty) AS total_revenue
FROM book1
GROUP BY transaction_hour
ORDER BY total_revenue DESC;
select month(str_to_date(trim(transaction_date),"%d-%m-%y")) as MONTH_name,count(*) as NO_Transaction from book1 GROUP BY MONTH_name ORDER BY NO_Transaction DESC ;
