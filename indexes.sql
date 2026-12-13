USE retail_sales_project;

CREATE INDEX idx_orders_order_date
ON orders(order_date);

CREATE INDEX idx_products_category
ON products(category);

SHOW INDEX FROM orders;