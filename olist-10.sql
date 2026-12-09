SELECT avg(number_of_items) as avg_order_items
FROM (
SELECT count(order_id) as number_of_items, order_id
from order_items
group by order_id) as number_items
;