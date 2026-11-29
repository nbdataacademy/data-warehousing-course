-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 15: Data Staging, Cleansing & Standardization
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS dirty_staging_rows (
  id INT,
  email VARCHAR(100),
  amt INT
);
INSERT INTO dirty_staging_rows (id, email, amt) VALUES
  (10, 'ALICE@GMAIL.COM', 250),
  (10, 'alice@gmail.com', 250),
  (11, NULL, -99);

CREATE TABLE IF NOT EXISTS cleansed_silver_table (
  id INT,
  clean_email VARCHAR(100),
  status VARCHAR(100)
);
INSERT INTO cleansed_silver_table (id, clean_email, status) VALUES
  (10, 'alice@gmail.com', 'Valid'),
  (11, 'MISSING', 'Quarantined');

-- SQL Scripts Used in Chapter 15

-- Script 1
SELECT DISTINCT id,
  LOWER(TRIM(email)) AS clean_email,
  CASE WHEN amt < 0 THEN NULL ELSE amt END
FROM stg_customers;
