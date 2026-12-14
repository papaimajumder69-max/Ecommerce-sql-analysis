-- 1. Create Ecommerce Tables
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    signup_date DATE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price REAL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    status TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Insert Sample Data
INSERT INTO customers VALUES
(1, 'Aarav Sen', 'Kolkata', '2026-01-10'),
(2, 'Priya Das', 'Mumbai', '2026-02-14'),
(3, 'Rohan Roy', 'Delhi', '2026-03-05'),
(4, 'Sneha Paul', 'Kolkata', '2026-04-18'),
(5, 'Vikram Bose', 'Bengaluru', '2026-05-22');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 800),
(102, 'Mechanical Keyboard', 'Electronics', 3200),
(103, 'Running Shoes', 'Fashion', 2500),
(104, 'Coffee Mug', 'Home', 400),
(105, 'Laptop Stand', 'Electronics', 1500);

INSERT INTO orders VALUES
(1001, 1, '2026-06-01', 'Completed'),
(1002, 2, '2026-06-03', 'Completed'),
(1003, 1, '2026-06-10', 'Completed'),
(1004, 3, '2026-06-12', 'Cancelled'),
(1005, 4, '2026-06-15', 'Completed');

INSERT INTO order_items VALUES
(1, 1001, 101, 2),
(2, 1001, 102, 1),
(3, 1002, 103, 1),
(4, 1003, 105, 2),
(5, 1004, 104, 3),
(6, 1005, 102, 1),
(7, 1005, 104, 2);

-- 3. Optimize Queries with Indexes
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_items_order ON order_items(order_id);
CREATE INDEX idx_items_product ON order_items(product_id);

-- 4. SELECT, WHERE, GROUP BY, ORDER BY + SUM & AVG (Category Revenue)
SELECT p.category,
       SUM(oi.quantity) AS total_units,
       SUM(oi.quantity * p.price) AS total_revenue,
       ROUND(AVG(oi.quantity * p.price), 2) AS avg_item_revenue
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
INNER JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 5. LEFT JOIN (All Customers Including Inactive Ones)
SELECT c.customer_id, c.name, c.city, COUNT(o.order_id) AS completed_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status = 'Completed'
GROUP BY c.customer_id, c.name, c.city
ORDER BY completed_orders DESC;

-- 6. Subquery (Customers Spending Above Average Order Value)
SELECT name, city
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.status = 'Completed'
    GROUP BY o.customer_id
    HAVING SUM(oi.quantity * p.price) > (
        SELECT AVG(order_total) FROM (
            SELECT SUM(oi2.quantity * p2.price) AS order_total
            FROM orders o2
            JOIN order_items oi2 ON o2.order_id = oi2.order_id
            JOIN products p2 ON oi2.product_id = p2.product_id
            WHERE o2.status = 'Completed'
            GROUP BY o2.order_id
        )
    )
);

-- 7. Create View for Analysis (Customer Revenue Summary)
DROP VIEW IF EXISTS customer_revenue_view;
CREATE VIEW customer_revenue_view AS
SELECT c.customer_id,
       c.name,
       c.city,
       COALESCE(SUM(oi.quantity * p.price), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status = 'Completed'
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name, c.city;

SELECT * FROM customer_revenue_view ORDER BY total_spent DESC;
