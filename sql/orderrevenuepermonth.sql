SELECT FORMAT(o.order_purchase_timestamp, 'yyyy-MM') AS order_month,
       COUNT(DISTINCT o.order_id) AS orders,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY FORMAT(o.order_purchase_timestamp, 'yyyy-MM')
ORDER BY order_month;