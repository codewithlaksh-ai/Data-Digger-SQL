-- Create the database and select it for use
CREATE DATABASE DataDigger;
USE DataDigger;

--------------------------------------- TABLE 1 -----------------------------------------------

-- Customers table: stores customer details
CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    name VARCHAR(30),
    email VARCHAR(30),
    address VARCHAR(150)
);

-- Insert 15 customers
INSERT INTO Customers (customer_id, name, email, address)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Jaipur, Rajasthan'),
(2, 'Amit Verma', 'amit@gmail.com', 'Delhi, India'),
(3, 'Priya Patel', 'priya@gmail.com', 'Ahmedabad, Gujarat'),
(4, 'Neha Singh', 'neha@gmail.com', 'Mumbai, Maharashtra'),
(5, 'Rohit Kumar', 'rohit@gmail.com', 'Patna, Bihar'),
(6, 'Sneha Joshi', 'sneha@gmail.com', 'Pune, Maharashtra'),
(7, 'Vikas Mehta', 'vikas@gmail.com', 'Surat, Gujarat'),
(8, 'Anjali Gupta', 'anjali@gmail.com', 'Lucknow, Uttar Pradesh'),
(9, 'Karan Malhotra', 'karan@gmail.com', 'Chandigarh, India'),
(10, 'Pooja Reddy', 'pooja@gmail.com', 'Hyderabad, Telangana'),
(11, 'Arjun Nair', 'arjun@gmail.com', 'Kochi, Kerala'),
(12, 'Simran Kaur', 'simran@gmail.com', 'Amritsar, Punjab'),
(13, 'Deepak Yadav', 'deepak@gmail.com', 'Gurgaon, Haryana'),
(14, 'Meera Shah', 'meera@gmail.com', 'Vadodara, Gujarat'),
(15, 'Aditya Jain', 'aditya@gmail.com', 'Indore, Madhya Pradesh');

-- Update: change the address of customer 1
UPDATE Customers 
SET address = 'Surat, Gujarat'
WHERE customer_id = 1;

-- Delete: remove customer 5
DELETE FROM Customers
WHERE customer_id = 5;

-- Search a customer by name
SELECT * FROM Customers
WHERE name = 'Alice' ;

-- View all customers
SELECT * FROM Customers;


--------------------------------------- TABLE 2 -----------------------------------------------

-- Orders table: each order belongs to a customer (foreign key)
CREATE TABLE Orders(
    order_id int PRIMARY KEY,
    customer_id int,
    order_date  DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert orders
INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES
(101, 1, '2026-01-05', 1500.00),
(102, 2, '2026-01-06', 2500.50),
(103, 3, '2026-01-07', 1200.00),
(104, 4, '2026-01-08', 3500.00),
(106, 6, '2026-01-10', 2200.00),
(107, 7, '2026-01-11', 4500.00),
(108, 8, '2026-01-12', 999.99),
(109, 9, '2026-01-13', 3200.00),
(110, 10, '2026-01-14', 2750.50),
(111, 11, '2026-01-15', 1600.00),
(112, 12, '2026-01-16', 5000.00),
(113, 13, '2026-01-17', 1250.00),
(114, 14, '2026-01-18', 4000.00),
(115, 15, '2026-01-19', 2100.00);


-- Fetch orders with ID between 106 and 115
SELECT * FROM Orders
WHERE order_id BETWEEN 106 AND  115;

-- Update: change the total amount of order 101
UPDATE Orders
set total_amount = 15000.50
WHERE order_id = 101;

-- Delete: remove order 106
DELETE FROM Orders
WHERE order_id = 106;

-- Fetch orders placed within a date range
SELECT * FROM Orders
WHERE order_date BETWEEN '2026-09-01' AND '2026-10-01';

-- Aggregate functions: highest, lowest and average order amount
SELECT
    MAX(total_amount) AS Highest_Order,
    MIN(total_amount) AS Lowest_Order,
    AVG(total_amount) AS Average_Order
FROM Orders;

-- View all orders
SELECT * FROM Orders;

--------------------------------------- TABLE 3 -----------------------------------------------

-- Products table: product details with price and stock
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(70),
    price DECIMAL(10,2),
    stock INT
);

-- Insert products
INSERT INTO Products (product_id, product_name, price, stock)
VALUES
(1, 'Laptop', 55000.00, 10),
(2, 'Smartphone', 25000.00, 25),
(3, 'Keyboard', 1200.00, 50),
(4, 'Mouse', 650.00, 40),
(5, 'Monitor', 15000.00, 15),
(6, 'Headphones', 2500.00, 30),
(7, 'Printer', 8500.00, 12),
(8, 'USB Drive', 500.00, 100),
(9, 'External Hard Disk', 4500.00, 20),
(10, 'Webcam', 1800.00, 18),
(11, 'Speaker', 3200.00, 22),
(12, 'Tablet', 18000.00, 14),
(13, 'Smart Watch', 5500.00, 16),
(14, 'Power Bank', 1500.00, 35),
(15, 'Router', 2200.00, 28);

-- Sort products by price, highest first
SELECT * FROM Products 
ORDER BY price DESC;

-- Update: change the price of the USB Drive
UPDATE Products
SET price = 5000.00
WHERE product_id = 8;

-- Delete: remove out-of-stock products
DELETE FROM Products
WHERE stock = 0;

-- Fetch products priced between 500 and 2000
SELECT * FROM Products
WHERE price BETWEEN 500 AND 2000;

-- Subquery + UNION: show the most expensive and the cheapest product together
SELECT product_name, price
FROM Products
WHERE price = (SELECT MAX(price) FROM Products)
UNION
SELECT product_name, price
FROM Products
WHERE price = (SELECT MIN(price) FROM Products);

-- View all products
SELECT * FROM Products;


--------------------------------------- TABLE 4 -----------------------------------------------

-- OrderDetails table: items inside each order (links Orders and Products)
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id       INT NOT NULL,
    product_id     INT NOT NULL,
    quantity      INT NOT NULL,
    sub_total      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert order items
INSERT INTO OrderDetails
(order_detail_id, order_id, product_id, quantity, sub_total)
VALUES
(1, 101, 1, 2, 110000.00),
(2, 102, 2, 1, 25000.00),
(3, 103, 3, 3, 3600.00),
(4, 104, 4, 2, 1300.00),
(5, 108 ,2, 1, 15000.00),
(6, 102, 6, 2, 5000.00),
(7, 107, 7, 1, 8500.00),
(8, 108, 8, 5, 2500.00),
(9, 109, 9, 2, 9000.00),
(10, 110, 10, 1, 1800.00),
(11, 111, 11, 2, 6400.00),
(12, 112, 12, 1, 18000.00),
(13, 113, 13, 2, 11000.00),
(14, 114, 14, 3, 4500.00),
(15, 115, 15, 2, 4400.00);


-- Fetch all items of order 101
SELECT * FROM OrderDetails
WHERE order_id = 101;

-- Calculate total revenue
SELECT SUM(quantity*sub_total) as total_revenue from OrderDetails;

-- Top 3 best-selling products by quantity
SELECT product_id, SUM(quantity) as total_quantity from OrderDetails
GROUP BY product_id 
ORDER BY total_quantity DESC LIMIT 3;

-- Count how many times product 1 (Laptop) was sold
SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE product_id = 1;

-- View all order details
SELECT * FROM OrderDetails;

