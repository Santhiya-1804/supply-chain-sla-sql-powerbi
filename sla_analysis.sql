USE supply_chain_sla;

SELECT
    order_id,
    order_date,
    dispatch_date,
    promised_days,
    DATEDIFF(dispatch_date, order_date) AS actual_dispatch_days,
    CASE
        WHEN DATEDIFF(dispatch_date, order_date) <= promised_days THEN 'On-Time'
        ELSE 'SLA Breached'
    END AS sla_status,
    warehouse_hub,
    category,
    order_value_inr,
    stock_status
FROM orders_sla;