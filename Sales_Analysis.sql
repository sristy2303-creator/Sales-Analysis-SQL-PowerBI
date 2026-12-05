CREATE DATABASE sales_analysis;
USE sales_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Rahul', 'Pune', 'India'),
(2, 'Priya', 'Mumbai', 'India'),
(3, 'Amit', 'Delhi', 'India'),
(4, 'Sneha', 'Pune', 'India'),
(5, 'Rohit', 'Bangalore', 'India');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Chair', 'Furniture', 5000),
(104, 'Table', 'Furniture', 8000),
(105, 'Headphones', 'Accessories', 2000);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-10'),
(1002, 2, 102, 2, '2026-01-12'),
(1003, 3, 103, 3, '2026-02-05'),
(1004, 1, 105, 2, '2026-02-10'),
(1005, 4, 104, 1, '2026-02-15'),
(1006, 5, 102, 1, '2026-03-01'),
(1007, 2, 101, 1, '2026-03-05'),
(1008, 3, 105, 4, '2026-03-10');

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

-- Query 1: Find total sales --

SELECT
    SUM(o.quantity * p.price) AS total_sales
FROM orders o
JOIN products p
ON o.product_id = p.product_id;

-- Query 2: Find top-selling products --

SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;

-- Query 3: Find sales by city --

SELECT
    c.city,
    SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Query 4: Find c ustomers who spent the most --

SELECT
    c.customer_name,
    SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Query 5: Find category-wise revenue --

SELECT
    p.category,
    SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category;

-- Query 6: Find monthly sales --

SELECT
    MONTH(order_date) AS month_number,
    SUM(o.quantity * p.price) AS monthly_sales
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY MONTH(order_date)
ORDER BY month_number;

-- Query 7: Use CASE WHEN --

SELECT
    order_id,
    quantity,
    CASE
        WHEN quantity >= 3 THEN 'High Quantity'
        WHEN quantity = 2 THEN 'Medium Quantity'
        ELSE 'Low Quantity'
    END AS order_status
FROM orders;

-- Query 8: Find customers who have not purchased anything --

SELECT
    c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Rank products by revenue. --

SELECT
    product_name,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS product_rank
FROM (
    SELECT
        p.product_name,
        SUM(o.quantity * p.price) AS revenue
    FROM orders o
    JOIN products p
    ON o.product_id = p.product_id
    GROUP BY p.product_name
) AS sales;





