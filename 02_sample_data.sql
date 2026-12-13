USE retail_sales_project;

INSERT INTO customers VALUES
(1, 'Aarav Shah', 'Pune', '2025-01-10'),
(2, 'Diya Rao', 'Mumbai', '2025-01-18'),
(3, 'Kabir Nair', 'Pune', '2025-02-02'),
(4, 'Meera Joshi', 'Nashik', '2025-02-14'),
(5, 'Ishaan Patel', 'Mumbai', '2025-03-01'),
(6, 'Anaya Kulkarni', 'Nagpur', '2025-03-12');

INSERT INTO products VALUES
(101, 'Notebook', 'Stationery', 80.00),
(102, 'Pen Set', 'Stationery', 120.00),
(103, 'Water Bottle', 'Accessories', 350.00),
(104, 'Backpack', 'Accessories', 900.00),
(105, 'Desk Lamp', 'Home', 650.00);

INSERT INTO orders VALUES
(1001, 1, '2025-01-20', 'Completed'),
(1002, 2, '2025-01-22', 'Completed'),
(1003, 1, '2025-02-05', 'Completed'),
(1004, 3, '2025-02-17', 'Completed'),
(1005, 4, '2025-03-03', 'Completed'),
(1006, 5, '2025-03-15', 'Cancelled'),
(1007, 2, '2025-03-20', 'Completed'),
(1008, 3, '2025-04-02', 'Completed');

INSERT INTO order_items VALUES
(1, 1001, 101, 3, 80.00),
(2, 1001, 102, 1, 120.00),
(3, 1002, 104, 1, 900.00),
(4, 1002, 103, 2, 350.00),
(5, 1003, 105, 1, 650.00),
(6, 1003, 101, 2, 80.00),
(7, 1004, 104, 1, 900.00),
(8, 1004, 102, 2, 120.00),
(9, 1005, 103, 1, 350.00),
(10, 1006, 105, 2, 650.00),
(11, 1007, 101, 5, 80.00),
(12, 1007, 103, 1, 350.00),
(13, 1008, 104, 1, 900.00),
(14, 1008, 105, 1, 650.00);

SELECT 'customers' AS table_name, COUNT(*) AS rows_loaded FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;order_items

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products AS p
JOIN order_items AS oi ON oi.product_id = p.product_id
JOIN orders AS o ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;