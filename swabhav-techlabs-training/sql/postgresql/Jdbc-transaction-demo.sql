CREATE TABLE accounts (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT CHECK(balance > 0)
);

INSERT INTO accounts (id, name, balance) VALUES
(1, 'Vivek', 10000),
(2, 'Rahul', 3000),
(3, 'Amit', 8000);

SELECT * FROM accounts;


-- This removes all rows (data) from the listed tables:
TRUNCATE TABLE accounts RESTART IDENTITY CASCADE;