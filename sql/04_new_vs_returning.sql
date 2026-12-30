WITH orders AS (
  SELECT user_id, sale_price,
         DATE_TRUNC(DATE(created_at), MONTH) AS month
  FROM `bigquery-public-data.thelook_ecommerce.order_items`
  WHERE status NOT IN ('Cancelled', 'Returned')
    AND created_at < TIMESTAMP(DATE_TRUNC(CURRENT_DATE(), MONTH))
),
first_purchase AS (
  SELECT user_id, MIN(month) AS first_month
  FROM orders
  GROUP BY user_id
)
SELECT o.month,
       IF(o.month = f.first_month, 'New', 'Returning') AS customer_type,
       SUM(o.sale_price) AS revenue
FROM orders AS o
JOIN first_purchase AS f USING (user_id)
GROUP BY month, customer_type