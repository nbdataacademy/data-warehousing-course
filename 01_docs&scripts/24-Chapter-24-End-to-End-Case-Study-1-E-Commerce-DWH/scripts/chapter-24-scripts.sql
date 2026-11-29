-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 24: End-to-End Case Study 1: E-Commerce DWH
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_e_commerce_sources (
  source VARCHAR(100),
  grain VARCHAR(100),
  refresh VARCHAR(100)
);
INSERT INTO raw_e_commerce_sources (source, grain, refresh) VALUES
  ('Orders', 'Order Line', 'Hourly CDC'),
  ('Customers', 'Customer ID', 'SCD Type 2'),
  ('Products', 'SKU', 'Daily');

-- SQL Scripts Used in Chapter 24

-- Script 1
fact_order_items (date_sk, cust_sk, prod_sk, qty, net_amt)
  JOIN dim_customer (SCD Type 2 history)
  JOIN dim_product  (Category, Brand)
  JOIN dim_date     (Calendar & Fiscal);
