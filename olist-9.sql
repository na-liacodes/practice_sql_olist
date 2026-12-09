SELECT 
count(*) as number_orders,
customer_state
FROM orders
JOIN customers
on orders.customer_id = customers.customer_id
WHERE customer_state = (
SELECT 
customer_state
from customers
group by customer_state
order by count(DISTINCT customer_unique_id)DESC
limit 1)
;