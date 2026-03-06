-- =====================================
-- DATABASE
-- =====================================

CREATE DATABASE IF NOT EXISTS simple_store;
USE simple_store;

-- =====================================
-- TABLE CUSTOMERS
-- =====================================

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20)
);

-- =====================================
-- TABLE PRODUCTS
-- =====================================

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- =====================================
-- TABLE ORDERS
-- =====================================

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    
    FOREIGN KEY (customer_id)
    REFERENCES customers(id)
);

-- =====================================
-- TABLE ORDER ITEMS
-- =====================================

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    
    FOREIGN KEY (order_id)
    REFERENCES orders(id),
    
    FOREIGN KEY (product_id)
    REFERENCES products(id)
);

-- =====================================
-- SAMPLE DATA
-- =====================================

INSERT INTO customers (name,email,phone) VALUES
('Andi', 'andi@email.com', '08123456789'),
('Budi', 'budi@email.com', '08123456788'),
('Siti', 'siti@email.com', '08123456787');

INSERT INTO products (name,price) VALUES
('Laptop', 12000000),
('Mouse', 150000),
('Keyboard', 300000);

INSERT INTO orders (customer_id,order_date) VALUES
(1,'2026-03-01'),
(2,'2026-03-02');

INSERT INTO order_items (order_id,product_id,quantity) VALUES
(1,1,1),
(1,2,2),
(2,3,1);