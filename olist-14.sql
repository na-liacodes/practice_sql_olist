SELECT
	(CASE 
		WHEN product_weight_g < 500.0 THEN 'light'
		WHEN product_weight_g > 2000.0 THEN 'heavy'
		ELSE 'medium' 
	END) as weight_tier,
	count(*) as total_products
FROM products
WHERE product_weight_g IS NOT NULL
GROUP BY weight_tier
ORDER BY total_products DESC
;