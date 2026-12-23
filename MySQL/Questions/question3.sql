# The question is to find the total payment according the payment method or mode.
CREATE DATABASE payment;
USE payment;
CREATE TABLE customer_info(
    customer_id INT PRIMARY KEY,
    customer VARCHAR(20),
    mode VARCHAR(20),
    city VARCHAR(20)
);
INSERT INTO customer_info (customer_id, customer, mode, city) VALUES
(101, 'Olivia Barrett', 'Netbanking', 'Portland'),
(102, 'Ethan Sinclair', 'Credit Card', 'Miami'),
(103, 'Maya Hernandez', 'Credit Card', 'Seattle'),
(104, 'Liam Donovan', 'Netbanking', 'Denver'),
(105, 'Sophia Nguyen', 'Credit Card', 'New Orleans'),
(106, 'Caleb Foster', 'Debit Card', 'Minneapolis'),
(107, 'Ava Patel', 'Debit Card', 'Phoenix'),
(108, 'Lucas Carter', 'Netbanking', 'Boston'),
(109, 'Isabella Martinez', 'Netbanking', 'Nashville'),
(110, 'Jackson Brooks', 'Credit Card', 'Boston');
SELECT * FROM customer_info;

SELECT mode,count(customer) AS total_payment FROM customer_info GROUP BY mode;

