use coffee_shop;
SHOW INDEX FROM book1;
create index idx_store_location on book1(store_location);
select* from book1 where store_location="astoria";
create INDEX idx_product_category on book1(product_category);
create INDEX idx_store_product on book1(store_location,product_type);
show INDEX from book1;
drop INDEX idx_product_category on book1;


#query optimization

EXPLAIN
SELECT *
FROM book1
WHERE store_location = 'Astoria';

EXPLAIN
SELECT *
FROM book1
WHERE store_location = 'Astoria'
AND product_type = 'Coffee';

EXPLAIN
SELECT *
FROM book1
WHERE product_type = 'Coffee';