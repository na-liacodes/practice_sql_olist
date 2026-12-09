SELECT 
--order_estimated_delivery_date as estimated_delivery, 
--order_delivered_customer_date as date_delivered,
round(avg(julianday(order_estimated_delivery_date) - julianday(order_delivered_customer_date)),1) as time_diff_avg,
customer_state
FROM orders
JOIN customers
on orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
AND julianday(order_estimated_delivery_date) > julianday(order_delivered_customer_date)
GROUP BY customer_state
order by time_diff_avg
;