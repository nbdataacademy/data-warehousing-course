-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 23: Data Governance, Security & Compliance
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS pii_protection_views (
  role VARCHAR(100),
  email_seen VARCHAR(100),
  region_seen VARCHAR(100)
);
INSERT INTO pii_protection_views (role, email_seen, region_seen) VALUES
  ('Admin/ETL', 'priya@mail.com', 'All Regions'),
  ('Analyst', 'p***@mail.com', 'South Only');

CREATE TABLE IF NOT EXISTS governance_controls (
  control VARCHAR(100),
  protects VARCHAR(100),
  layer VARCHAR(100)
);
INSERT INTO governance_controls (control, protects, layer) VALUES
  ('RBAC', 'Table access', 'Database'),
  ('Masking', 'Phone / Email', 'Column'),
  ('Row Policy', 'Tenant / Geo', 'Row');

-- SQL Scripts Used in Chapter 23

-- Script 1
CREATE MASKING POLICY mask_email AS (val STRING)
RETURNS STRING -> CASE
  WHEN CURRENT_ROLE() = 'ADMIN' THEN val
  ELSE CONCAT('***@', SPLIT_PART(val,'@',2)) END;
