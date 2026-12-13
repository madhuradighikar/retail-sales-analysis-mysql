USE retail_sales_project;

SELECT
    order_id,
    customer_name,
    order_date,
    order_total
FROM order_totals
WHERE order_status = 'Completed'
  AND order_total > (
      SELECT AVG(order_total)
      FROM order_totals
      WHERE order_status = 'Completed'
  )
ORDER BY order_total DESC;