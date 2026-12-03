CREATE DATABASE IF NOT EXISTS supply_chain_sla;
USE supply_chain_sla;

DROP TABLE IF EXISTS orders_sla;
CREATE TABLE orders_sla (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    dispatch_date DATE,
    promised_days INT,
    warehouse_hub VARCHAR(50),
    category VARCHAR(50),
    order_value_inr INT,
    stock_status VARCHAR(30)
);