create database shopping_db;
use shopping_db;
create table Customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    state VARCHAR(50),
    email VARCHAR(100)
);
create table Products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
create table Orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
create table Order_Items(
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers (name, state, email) VALUES
('Aarav Sharma', 'Maharashtra', 'aarav@gmail.com'),
('Priya Singh', 'Delhi', 'priya@gmail.com'),
('Rohit Patil', 'Karnataka', 'rohit@gmail.com'),
('Sneha Gupta', 'Maharashtra', 'sneha@gmail.com'),
('Vivek Soni', 'Gujarat', 'vivek@gmail.com');
INSERT INTO Products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 55000, 20),
('Mobile Phone', 'Electronics', 18000, 8),
('Headphones', 'Accessories', 1500, 50),
('Shoes', 'Fashion', 2500, 5),
('Smart Watch', 'Electronics', 4000, 15);
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2025-01-10'),
(2, '2025-01-15'),
(3, '2025-02-01'),
(1, '2025-02-12'),
(4, '2025-02-20');
INSERT INTO Order_Items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 55000),
(1, 3, 2, 1500),
(2, 2, 1, 18000),
(3, 4, 1, 2500),
(4, 5, 1, 4000),
(5, 3, 3, 1500),
(5, 2, 1, 18000);

-- a) Select customers by state

SELECT * FROM Customers
WHERE state = 'Maharashtra';

-- b) Highest selling product (by quantity)

SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY total_sold DESC
LIMIT 1;

-- c) Total revenue by product

SELECT p.product_name, SUM(oi.price * oi.quantity) AS total_revenue
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id;

-- d) Top customers (by total spending)

SELECT c.name, SUM(oi.price * oi.quantity) AS total_spent
FROM Order_Items oi
JOIN Orders o ON oi.order_id = o.order_id
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- e) Stock shortage (stock < 10)

SELECT * FROM Products
WHERE stock < 10;

-- f) Orders in last 30 days

SELECT * FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- g) Group by category (total revenue per category)

SELECT p.category, SUM(oi.price * oi.quantity) AS category_revenue
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.category;

-- h) Join all tables (full order details)

SELECT 
    c.name AS customer_name,
    c.state,
    p.product_name,
    oi.quantity,
    oi.price,
    o.order_date
FROM Order_Items oi
JOIN Orders o ON oi.order_id = o.order_id
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON oi.product_id = p.product_id
ORDER BY o.order_date;

-- 8. Create a View: Full Order Details

CREATE VIEW full_order_details AS
SELECT 
    o.order_id,
    o.order_date,
    c.name AS customer_name,
    c.email,
    p.product_name,
    p.category,
    oi.quantity,
    oi.price,
    oi.quantity * oi.price AS total_amount
FROM Order_Items oi
JOIN Orders o ON oi.order_id = o.order_id
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON oi.product_id = p.product_id;
