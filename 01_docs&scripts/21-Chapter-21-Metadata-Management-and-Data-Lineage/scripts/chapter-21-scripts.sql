-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 21: Metadata Management & Data Lineage
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS data_catalog_entry (
  field VARCHAR(100),
  owner VARCHAR(100),
  sla VARCHAR(100)
);
INSERT INTO data_catalog_entry (field, owner, sla) VALUES
  ('revenue', 'Finance Ops', 'Daily 06:00'),
  ('cust_sk', 'Data Eng', 'Daily 05:30');
