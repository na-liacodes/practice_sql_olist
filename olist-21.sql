-- Peak Shopping Hours: Using strftime('%H', order_purchase_timestamp) on the orders table, 
-- group every order into four time-of-day blocks:
-- 	• 'Night' ('00' to '05')
-- 	• 'Morning' ('06' to '11')
-- 	• 'Afternoon' ('12' to '17')
-- 	• 'Evening' ('18' to '23')
-- Count the total orders in each time block, ordered from busiest to quietest.
SELECT 
	(CASE 
		WHEN strftime('%H', order_purchase_timestamp) IN ('00','01','02','03','04','05') THEN 'Night'
		WHEN strftime('%H', order_purchase_timestamp) IN ('06','07','08','09','10','11') THEN 'Morning'
		WHEN strftime('%H', order_purchase_timestamp) IN ('12','13','14','15','16','17') THEN 'Afternoon'
		ELSE 'Evening'
	END) as time_purchase,
	count(*) as total_orders
FROM orders
GROUP BY time_purchase
ORDER BY total_orders DESC
;