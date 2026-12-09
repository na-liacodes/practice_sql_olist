SELECT order_items.price, product_category_name_translation.product_category_name_english
FROM products
INNER JOIN order_items
on products.product_id = order_items.product_id
INNER JOIN product_category_name_translation
on products.product_category_name = product_category_name_translation.product_category_name
ORDER BY price DESC
LIMIT 10
;