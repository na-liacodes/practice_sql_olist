WITH seller_stats AS (
SELECT 
seller_id,
COUNT(*) AS number_sales,
SUM(price) AS total_revenue
FROM order_items
GROUP BY seller_id
)
SELECT 
COUNT(*) AS high_volume_sellers,
ROUND(AVG(total_revenue), 2) AS avg_total_revenue
FROM seller_stats
WHERE number_sales > 100
;
