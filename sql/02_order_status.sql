SELECT DATE(created_at) AS order_date, status, order_id
FROM `bigquery-public-data.thelook_ecommerce.order_items`
WHERE created_at < TIMESTAMP(DATE_TRUNC(CURRENT_DATE(), MONTH))