SELECT
	(CASE 
		WHEN strftime('%w', order_purchase_timestamp) = '6' THEN 'Weekend'
		WHEN strftime('%w', order_purchase_timestamp) = '0' THEN 'Weekend' 
		ELSE 'Weekday'
	END) as type_purchase,
	count(*) as number_purchases
FROM orders
GROUP BY type_purchase
;
	