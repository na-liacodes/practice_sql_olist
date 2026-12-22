-- Shipping Cost Burden by Category: For each English product category, calculate the total item revenue, total shipping cost, and the shipping-to-price ratio( rounded to 2 decimals). 
-- Show the top 10 categories with the highest shipping ratio (filtering out categories with fewer than 50 items sold).
SELECT 
	e.product_category_name_english, 
	sum(o.price) as total_revenue, 
	sum(o.freight_value) as total_shipping,
	round((SUM(o.freight_value) * 100.0 / SUM(o.price)),2) as cost_ratio
FROM order_items o
JOIN products p 
	on o.product_id = p.product_id
JOIN product_category_name_translation e
	on p.product_category_name = e.product_category_name
GROUP BY product_category_name_english
HAVING count(o.price) > 49
ORDER BY cost_ratio DESC
LIMIT 10
;