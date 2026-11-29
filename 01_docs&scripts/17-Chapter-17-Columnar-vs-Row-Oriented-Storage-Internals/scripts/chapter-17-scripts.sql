-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 17: Columnar vs. Row-Oriented Storage Internals
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS rowstore_vs_columnar (
  storage VARCHAR(100),
  reads_for_sum VARCHAR(100),
  compression VARCHAR(100)
);
INSERT INTO rowstore_vs_columnar (storage, reads_for_sum, compression) VALUES
  ('Rowstore', 'All 50 cols', 'Low'),
  ('Columnar', 'Only 1 col', '10x Higher');

-- SQL Scripts Used in Chapter 17

-- Script 1
SELECT Country, SUM(Score)
FROM Customers;  -- Scans ONLY 2 columns!
-- Dictionary encoding: [USA, India, USA]
-- Micro-partition min/max skips 95% blocks;
