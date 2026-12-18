SELECT COUNT(*) AS delivered_orders,
       AVG(DATEDIFF(day, order_purchase_timestamp, order_delivered_customer_date) * 1.0) AS avg_delivery_days,
       CAST(100.0 * SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END)
            / COUNT(*) AS DECIMAL(5,2)) AS pct_late
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;