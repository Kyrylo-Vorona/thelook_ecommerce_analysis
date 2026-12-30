SELECT
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT id) AS duplicate_ids,
  COUNTIF(sale_price IS NULL) AS null_prices,
  COUNTIF(sale_price <= 0) AS non_positive_prices,
  COUNTIF(created_at > CURRENT_TIMESTAMP()) AS future_dates,
  COUNTIF(shipped_at < created_at) AS shipped_before_created
FROM `bigquery-public-data.thelook_ecommerce.order_items`;