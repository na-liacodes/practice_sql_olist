SELECT payment_type, round(AVG(payment_installments),2) AS avg_installments, payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY payment_value DESC
;