use coffee_shop;

CREATE TABLE accounts_demo (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(50),
    balance DECIMAL(10,2)
);
INSERT INTO accounts_demo
VALUES
(1, 'Rahul', 20000),
(2, 'Priya', 15000);
START TRANSACTION ;
update accounts_demo set balance=balance-2000 WHERE account_id = 1;  update accounts_demo set balance=balance+2000 WHERE account_id = 2; COMMIT;
SELECT* from accounts_demo;
START TRANSACTION ;
update accounts_demo set balance=balance+2000 WHERE account_id = 1; ROLLBACK;

START TRANSACTION;

UPDATE accounts_demo
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT first_update;

UPDATE accounts_demo
SET balance = balance + 1000
WHERE account_id = 2;

ROLLBACK TO SAVEPOINT first_update;    #fisrt update will remain ..but after save point it get reverted by rollback

COMMIT;
SELECT * from accounts_demo;