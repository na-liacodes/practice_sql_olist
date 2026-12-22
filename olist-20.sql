-- Payment Types by Order Value Tier: First, use a CTE to calculate the total payment value per order_id. 
-- Then, in your main query, classify each order as 'Small (< $50)', 'Medium ($50 - $150)', or 'Large (> $150)', and count how many orders fall into each tier.
WITH sum_payments AS (
	SELECT 
		o.order_id, 
		sum(p.payment_value) as total_payment
	FROM orders o 
	JOIN order_payments p ON o.order_id = p.order_id
	GROUP BY o.order_id
)
SELECT
	(CASE
		WHEN total_payment < 50 THEN 'Small'
		WHEN total_payment > 150 THEN 'Large'
		ELSE 'Medium'
	END ) as size_payment,
	count(*) as total_orders
FROM sum_payments
GROUP BY size_payment
ORDER by total_orders DESC
;