USE retail_sales_project;

CREATE OR REPLACE VIEW order_totals AS
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    c.customer_name,
    o.order_date,
    o.order_status;
    
SELECT * FROM order_totals
ORDER BY order_total DESC;