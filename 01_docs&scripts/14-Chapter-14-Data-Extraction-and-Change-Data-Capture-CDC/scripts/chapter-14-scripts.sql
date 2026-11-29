-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 14: Data Extraction & Change Data Capture (CDC)
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS source_change_stream (
  op VARCHAR(100),
  id INT,
  updated_at VARCHAR(100)
);
INSERT INTO source_change_stream (op, id, updated_at) VALUES
  ('INSERT', 501, '10:01:00'),
  ('UPDATE', 102, '10:04:12'),
  ('DELETE', 088, '10:06:45');

CREATE TABLE IF NOT EXISTS extraction_strategy (
  method VARCHAR(100),
  source_load VARCHAR(100),
  captures_delete VARCHAR(100)
);
INSERT INTO extraction_strategy (method, source_load, captures_delete) VALUES
  ('Full Load', 'High on big tbl', 'Yes'),
  ('Watermark', 'Medium', 'No (Soft del)'),
  ('Log CDC', 'Near Zero', 'Yes');

-- SQL Scripts Used in Chapter 14

-- Script 1
-- High-Watermark Incremental:
SELECT * FROM orders
WHERE updated_at > :last_run_watermark;
-- Log-Based CDC reads DB WAL / redo logs;
