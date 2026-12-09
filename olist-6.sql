SELECT strftime('%Y-%m', order_purchase_timestamp) as order_date,
count(*) as total_orders
FROM orders
GROUP BY order_date
order by order_date
;