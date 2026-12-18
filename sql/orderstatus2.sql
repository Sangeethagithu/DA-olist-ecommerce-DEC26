SELECT order_status,
       COUNT(*) AS orders,
       CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS pct
FROM orders
GROUP BY order_status
ORDER BY orders DESC;