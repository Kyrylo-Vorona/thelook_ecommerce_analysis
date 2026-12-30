# Project Overview
TheLook is a fictitious eCommerce clothing site developed by the Looker team. The dataset contains information about customers, products, orders, logistics, and web events. The project aims to transform source data from public datasets available in Google BigQuery into various models to monitor business performance. This portfolio piece demonstrates how data can be structured and analyzed to answer key business questions.

## Key findings
- Monthly revenue roughly doubled year on year (Nov 2026 vs Nov 2025).
- Search signups bring about 70% of profit.
- About 25% of order items are cancelled or returned.
- 1 in 3 sessions with a cart ends without a purchase.

## Data quality
Checked table: `order_items`, 181,062 rows, 30 Dec 2026.

| Check | Result | Action |
|---|---|---|
| Duplicate IDs | 0 | none needed |
| Missing prices | 0 | none needed |
| Zero or negative prices | 0 | none needed |
| Future `created_at` | 1,467 (0.8%) | filtered out in SQL |
| `shipped_at` earlier than `created_at` | 35,330 (19.5%) | kept; `shipped_at` is not used in this analysis |

Note: thelook_ecommerce is a synthetic dataset. Delivery time analysis would need these timestamps investigated first.

# Dashboard
Revenue and profit exclude cancelled and returned orders. Data runs through Nov 2026.

## Revenue trend
Total value of items sold per month since 2019. Monthly revenue reached about $335K in Nov 2026, roughly twice the level of Nov 2025.

<img src="screenshots/revenue_trend.png" alt="Revenue trend" width="550">

## Profit by category
Profit is sale price minus product cost. Total profit is $3.87M with a 51.9% margin. Outerwear & Coats, Jeans and Sweaters earn the most.

<img src="screenshots/profit.png" alt="Profit by category" width="550">

## Profit by signup channel
Customers are grouped by the traffic source through which they signed up. Search brings about 70% of profit. Marketing costs are not in the data, so this does not show which channel pays off best.

<img src="screenshots/segments.png" alt="Profit by signup channel" width="550">

## Order items by status
Share of all ordered items in each status. About 25% are cancelled (14.9%) or returned (10.1%).

<img src="screenshots/order_status.png" alt="Order items by status" width="550">

## Purchase funnel
Website sessions that moved from product view to cart to purchase, last 12 full months. 1 in 3 sessions with a cart ends without a purchase. Hypothesis: showing delivery costs earlier may help (to be A/B tested).

<img src="screenshots/funnel.png" alt="Purchase funnel" width="550">

## New vs returning customers
A customer is "new" in the month of their first purchase and "returning" in later months. In Nov 2026, returning customers brought about 38% of revenue. About 60% of year-on-year growth came from new customers.

<img src="screenshots/customers.png" alt="New vs returning customers" width="550">
