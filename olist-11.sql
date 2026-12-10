WITH payment_per_customer as (
SELECT SUM(p.payment_value) as total_spend, c.customer_unique_id
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id
)
SELECT AVG(total_spend) as total_avg
FROM payment_per_customer
;