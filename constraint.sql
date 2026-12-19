use coffee_shop;
create TABLE customer_demo(customer_id int PRIMARY KEY,name VARCHAR(50));
INSERT INTO customer_demo VALUES(101,"nikku"),(102,"altu"),(103,"rahul");
select * from customer_demo;
CREATE TABLE employees_demo (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    employee_age int CHECK(employee_age>18),
    emplyee_no int UNIQUE 
);
insert into employees_demo VALUES(1001,"amit",19,123),(1002,"ramesh",20,1234);
SELECT * FROM employees_demo;
insert into employees_demo VALUE(1003,"rittu",30,12345);
SHOW CREATE TABLE employees_demo;
DESCRIBE employees_demo;