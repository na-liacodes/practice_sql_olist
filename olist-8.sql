SELECT order_id, product_id, price
FROM order_items
WHERE 
price > (SELECT avg(price) FROM order_items)
ORDER BY price DESC
;