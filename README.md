# Supply Chain Order & Inventory SLA Tracker (SQL + Power BI)

An end-to-end SQL and Power BI project calculating dispatch turnaround times, flagging SLA breaches, and tracking at-risk order value in INR across hubs, categories, and stock statuses.

## Dashboard Preview
![Dashboard Preview](dashboard_preview.png)

## SQL Transformation (`sla_analysis.sql`)
- Used `DATEDIFF(dispatch_date, order_date)` in MySQL to compute `actual_dispatch_days`.
- Applied a `CASE` statement comparing `actual_dispatch_days` against `promised_days` to classify orders as `On-Time` or `SLA Breached`.

## Key DAX Measures
- `Total Order Value INR`: `SUM(orders_sla_enriched[order_value_inr])`
- `On-Time SLA %`: Share of orders meeting dispatch SLA targets
- `SLA Breach Count`: Count of orders with `sla_status = "SLA Breached"`
- `At-Risk Order Value INR`: Rupee order value tied to breached SLA orders

## Key Takeaways
- Highlights which warehouse hubs and product categories carry the highest rupee value in SLA breaches, especially where stock is delayed or partial.