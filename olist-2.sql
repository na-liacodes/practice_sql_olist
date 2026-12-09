SELECT customer_state, count (customer_unique_id) AS number_customers
FROM customers
GROUP BY customer_state
ORDER BY number_customers DESC
LIMIT 5
;