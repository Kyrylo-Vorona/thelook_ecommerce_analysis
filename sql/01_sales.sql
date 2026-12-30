SELECT DATE(oi.created_at) AS order_date,
       oi.order_id, oi.user_id, oi.status, oi.sale_price,
       p.cost, p.category, p.name AS product_name,
       u.country, u.gender, u.age, u.traffic_source
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` AS u ON oi.user_id = u.id
WHERE oi.status NOT IN ('Cancelled', 'Returned')
  AND oi.created_at < TIMESTAMP(DATE_TRUNC(CURRENT_DATE(), MONTH))