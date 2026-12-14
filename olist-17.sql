SELECT
	(CASE 
		WHEN julianday(order_estimated_delivery_date) - julianday(order_delivered_customer_date) > 0 THEN 'Late'
		ELSE 'On time or Early'
	END) as time_arrival,
	count(*) as amount_deliveries,
	round(avg(r.review_score),1) as avg_review
FROM orders o
JOIN order_reviews r 
	ON o.order_id = r.order_id
WHERE 
	o.order_status = 'delivered'
	AND o.order_delivered_customer_date IS NOT NULL
GROUP BY time_arrival
;