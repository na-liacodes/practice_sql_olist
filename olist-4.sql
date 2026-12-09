SELECT 
sum(freight_value) AS sum_freight, 
round(avg(price),2) AS avg_price
FROM order_items;