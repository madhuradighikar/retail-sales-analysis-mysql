USE retail_sales_project;

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products AS p
JOIN order_items AS oi ON oi.product_id = p.product_id
JOIN orders AS o ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY category_revenue DESC;