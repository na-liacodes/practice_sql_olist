SELECT
order_status,
COUNT(order_status) AS number_orders,
ROUND(COUNT(order_status) * 100.0 / (SELECT COUNT(*) FROM orders), 3) AS percentage
FROM orders
GROUP BY order_status
ORDER BY number_orders DESC;