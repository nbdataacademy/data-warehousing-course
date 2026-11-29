-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 25: End-to-End Case Study 2: Fintech / Loan DWH
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS loan_ledger_events (
  loan_id VARCHAR(100),
  event VARCHAR(100),
  amount INT
);
INSERT INTO loan_ledger_events (loan_id, event, amount) VALUES
  ('L-701', 'DISBURSED', 50000),
  ('L-701', 'EMI_PAID', 4500),
  ('L-701', 'BAL_EOD', 45500);

CREATE TABLE IF NOT EXISTS fintech_audit_summary (
  loan_id VARCHAR(100),
  principal VARCHAR(100),
  eod_bal VARCHAR(100)
);
INSERT INTO fintech_audit_summary (loan_id, principal, eod_bal) VALUES
  ('L-701', '50,000.00', '45,500.00');
