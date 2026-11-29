-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 02: Core Components of a Data Warehouse
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_source_orders (
  ord_id INT,
  cust VARCHAR(100),
  city VARCHAR(100),
  amt NUMERIC(10, 2)
);
INSERT INTO raw_source_orders (ord_id, cust, city, amt) VALUES
  (101, 'ananya', 'hyd', 450.00),
  (102, 'Rahul', 'BLR', 1200.50),
  (103, 'Rahul', 'BLR', 1200.50);

CREATE TABLE IF NOT EXISTS warehouse_fact_sales (
  cust_sk INT,
  city VARCHAR(100),
  net_amt NUMERIC(10, 2)
);
INSERT INTO warehouse_fact_sales (cust_sk, city, net_amt) VALUES
  (1001, 'Hyderabad', 450.00),
  (1002, 'Bengaluru', 1200.50);
