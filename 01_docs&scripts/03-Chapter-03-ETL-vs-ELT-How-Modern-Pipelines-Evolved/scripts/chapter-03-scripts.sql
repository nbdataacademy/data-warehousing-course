-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 03: ETL vs. ELT: How Modern Pipelines Evolved
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_store_events (
  id INT,
  raw_amt INT,
  curr VARCHAR(100)
);
INSERT INTO raw_store_events (id, raw_amt, curr) VALUES
  (1, 8300, 'INR'),
  (2, 100, 'USD'),
  (3, NULL, 'INR');

CREATE TABLE IF NOT EXISTS unified_clean_table (
  id INT,
  usd_amt NUMERIC(10, 2),
  mode VARCHAR(100)
);
INSERT INTO unified_clean_table (id, usd_amt, mode) VALUES
  (1, 100.00, 'Clean'),
  (2, 100.00, 'Clean'),
  (3, 0.00, 'Defaulted');

-- SQL Scripts Used in Chapter 03

-- Script 1
-- ETL: Extract -> Informatica -> Load
-- ELT: Extract -> Load Raw -> SQL/dbt
SELECT id, COALESCE(raw_amt,0) AS amt
FROM raw_events;
