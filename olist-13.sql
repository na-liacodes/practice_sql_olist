WITH customer_stats AS (
SELECT 
c.customer_unique_id AS unique_customers,
COUNT(DISTINCT o.order_id) AS number_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING number_orders > 1
),
all_unique AS (
SELECT count(DISTINCT customer_unique_id) AS total_unique_customers
FROM customers
)
SELECT 
count(unique_customers) AS number_customers,
(COUNT(unique_customers) * 100.0 / total_unique_customers) as customer_percentage
FROM customer_stats, all_unique
;