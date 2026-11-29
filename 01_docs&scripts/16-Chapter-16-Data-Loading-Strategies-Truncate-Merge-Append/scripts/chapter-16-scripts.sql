-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 16: Data Loading Strategies (Truncate, Merge, Append)
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS staging_batch (
  ord_id INT,
  status VARCHAR(100),
  amt INT
);
INSERT INTO staging_batch (ord_id, status, amt) VALUES
  (901, 'SHIPPED', 120),
  (902, 'NEW', 85);

CREATE TABLE IF NOT EXISTS target_fact_orders (
  ord_id INT,
  status VARCHAR(100),
  action VARCHAR(100)
);
INSERT INTO target_fact_orders (ord_id, status, action) VALUES
  (901, 'SHIPPED', 'Updated'),
  (902, 'NEW', 'Inserted');

-- SQL Scripts Used in Chapter 16

-- Script 1
MERGE INTO fact_orders t USING stg_orders s
ON t.order_id = s.order_id
WHEN MATCHED THEN UPDATE SET t.status = s.status
WHEN NOT MATCHED THEN INSERT VALUES (...);
