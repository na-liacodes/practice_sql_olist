SELECT
	(CASE 
		WHEN payment_installments > 1 then 'installments'
		ELSE 'single payment' 
		END) as type_payment,
		count(*) as number_payments,
		round( AVG(payment_value), 2) as avg_value
FROM order_payments
GROUP BY type_payment
;