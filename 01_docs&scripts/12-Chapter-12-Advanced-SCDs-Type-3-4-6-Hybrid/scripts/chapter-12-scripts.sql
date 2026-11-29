-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 12: Advanced SCDs (Type 3, 4, 6 Hybrid)
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS type_3_region_change (
  id VARCHAR(100),
  curr_reg VARCHAR(100),
  prev_reg VARCHAR(100)
);
INSERT INTO type_3_region_change (id, curr_reg, prev_reg) VALUES
  ('E1', 'South', 'West'),
  ('E2', 'North', 'North');

CREATE TABLE IF NOT EXISTS type_6_hybrid_table (
  sk INT,
  hist_city VARCHAR(100),
  curr_city VARCHAR(100),
  is_curr VARCHAR(100)
);
INSERT INTO type_6_hybrid_table (sk, hist_city, curr_city, is_curr) VALUES
  (101, 'Mumbai', 'Pune', 'N'),
  (102, 'Pune', 'Pune', 'Y');
