WITH s AS (
  SELECT session_id,
         DATE_TRUNC(DATE(MIN(created_at)), MONTH) AS month,
         MIN(IF(event_type = 'product', created_at, NULL)) AS p,
         MIN(IF(event_type = 'cart', created_at, NULL)) AS c,
         MAX(IF(event_type = 'purchase', created_at, NULL)) AS b
  FROM `bigquery-public-data.thelook_ecommerce.events`
  WHERE created_at < TIMESTAMP(DATE_TRUNC(CURRENT_DATE(), MONTH))
  GROUP BY session_id
)
SELECT month, '1. Product view' AS stage, COUNTIF(p IS NOT NULL) AS sessions FROM s GROUP BY month
UNION ALL
SELECT month, '2. Cart', COUNTIF(c >= p) FROM s GROUP BY month
UNION ALL
SELECT month, '3. Purchase', COUNTIF(c >= p AND b >= c) FROM s GROUP BY month