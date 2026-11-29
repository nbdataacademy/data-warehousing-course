-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 11: Slowly Changing Dimensions (SCD Type 0, 1, 2)
-- Module: Phase 2 · Core Modeling | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS dim_customer (
  sk INT,
  id VARCHAR(100),
  city VARCHAR(100),
  curr VARCHAR(100)
);
INSERT INTO dim_customer (sk, id, city, curr) VALUES
  (101, 'C1', 'Mumbai', 'Y');

-- SQL Scripts Used in Chapter 11

-- Script 1
-- 1. Expire old row:
UPDATE dim_customer SET end_dt=TODAY, is_curr='N' WHERE sk=101;
-- 2. Insert new version:
INSERT INTO dim_customer VALUES (102,'C1','Pune',TODAY,'9999-12-31','Y');
