-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 07: Fact Tables Deep Dive
-- Module: Phase 2 · Core Modeling | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS account_balances (
  date VARCHAR(100),
  acct VARCHAR(100),
  balance INT
);
INSERT INTO account_balances (date, acct, balance) VALUES
  ('Jan 01', 'A-1', 1000),
  ('Jan 02', 'A-1', 1000),
  ('Jan 03', 'A-1', 1200);

CREATE TABLE IF NOT EXISTS fact_types_summary (
  fact_type VARCHAR(100),
  row_meaning VARCHAR(100),
  example VARCHAR(100)
);
INSERT INTO fact_types_summary (fact_type, row_meaning, example) VALUES
  ('Transaction', '1 event', 'Order Line'),
  ('Periodic', 'End of day/mo', 'Inventory'),
  ('Accumulating', 'Lifecycle', 'Loan Claim');
