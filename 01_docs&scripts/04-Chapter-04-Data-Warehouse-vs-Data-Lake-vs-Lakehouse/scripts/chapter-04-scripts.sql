-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 04: Data Warehouse vs. Data Lake vs. Lakehouse
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS incoming_mixed_data (
  source VARCHAR(100),
  format VARCHAR(100),
  schema VARCHAR(100)
);
INSERT INTO incoming_mixed_data (source, format, schema) VALUES
  ('Orders DB', 'Rows/Cols', 'Strict'),
  ('App Logs', 'JSON', 'Flexible'),
  ('Support', 'Audio/PDF', 'Unstructured');

CREATE TABLE IF NOT EXISTS storage_selection_matrix (
  platform VARCHAR(100),
  best_for VARCHAR(100),
  governance VARCHAR(100)
);
INSERT INTO storage_selection_matrix (platform, best_for, governance) VALUES
  ('Warehouse', 'BI & Finance SQL', 'High'),
  ('Data Lake', 'Raw ML & Logs', 'Low'),
  ('Lakehouse', 'Unified BI + AI', 'High');
