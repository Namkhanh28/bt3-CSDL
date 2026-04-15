CREATE DATABASE cntt3_database;
USE cntt3_database; 
DROP TABLE orders;
DROP TABLE  customers;

CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK(age > 0)
);

CREATE TABLE orders(
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    date_order DATE DEFAULT(CURRENT_DATE()),
    total_price_order DECIMAL(18,4) CHECK(total_price_order >= 0),
    customer_id INT, 

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);