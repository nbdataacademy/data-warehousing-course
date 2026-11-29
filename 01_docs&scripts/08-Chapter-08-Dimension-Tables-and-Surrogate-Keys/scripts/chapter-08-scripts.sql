-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 08: Dimension Tables & Surrogate Keys
-- Module: Phase 2 · Core Modeling | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS two_source_systems (
  src VARCHAR(100),
  src_id INT,
  name VARCHAR(100)
);
INSERT INTO two_source_systems (src, src_id, name) VALUES
  ('CRM', 101, 'Priya Nair'),
  ('ERP', 101, 'TechCorp'),
  ('Web', 101, 'GuestUser');

CREATE TABLE IF NOT EXISTS dim_customer (
  cust_sk INT,
  src VARCHAR(100),
  nat_id INT,
  name VARCHAR(100)
);
INSERT INTO dim_customer (cust_sk, src, nat_id, name) VALUES
  (1, 'CRM', 101, 'Priya Nair'),
  (2, 'ERP', 101, 'TechCorp'),
  (3, 'Web', 101, 'GuestUser');

-- SQL Scripts Used in Chapter 08

-- Script 1
CREATE TABLE dim_customer (
  customer_sk INT PRIMARY KEY,
  source_sys  VARCHAR(10),
  source_id   INT,  -- Natural Key
  full_name   VARCHAR(100)
);
