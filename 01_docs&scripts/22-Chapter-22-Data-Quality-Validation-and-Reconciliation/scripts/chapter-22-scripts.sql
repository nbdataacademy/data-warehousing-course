-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 22: Data Quality, Validation & Reconciliation
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS reconciliation_check (
  check_name VARCHAR(100),
  source_val VARCHAR(100),
  dwh_val VARCHAR(100)
);
INSERT INTO reconciliation_check (check_name, source_val, dwh_val) VALUES
  ('Row Count', '12,450', '12,450'),
  ('Total Sales', '984,200.00', '984,200.00'),
  ('Null Keys', 0, 0);

CREATE TABLE IF NOT EXISTS validation_scorecard (
  test VARCHAR(100),
  result VARCHAR(100),
  action VARCHAR(100)
);
INSERT INTO validation_scorecard (test, result, action) VALUES
  ('Count Match', 'PASS', 'Publish Gold'),
  ('Sum Match', 'PASS', 'Notify Slack'),
  ('Orphan FK', '0 found', 'Clean');

-- SQL Scripts Used in Chapter 22

-- Script 1
SELECT COUNT(*) cnt, SUM(net_amt) total
FROM stg_orders
EXCEPT
SELECT COUNT(*) cnt, SUM(net_amt) total FROM fact_orders;
