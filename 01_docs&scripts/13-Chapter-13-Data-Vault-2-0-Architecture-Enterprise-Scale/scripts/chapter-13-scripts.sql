-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 13: Data Vault 2.0 Architecture (Enterprise Scale)
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_enterprise_feeds (
  feed VARCHAR(100),
  key VARCHAR(100),
  attr VARCHAR(100)
);
INSERT INTO raw_enterprise_feeds (feed, key, attr) VALUES
  ('CRM', 'C-10', 'Email'),
  ('Billing', 'C-10', 'Plan'),
  ('Orders', 'O-99', 'C-10 + P-5');

CREATE TABLE IF NOT EXISTS vault_layer_purpose (
  entity VARCHAR(100),
  stores VARCHAR(100),
  update_mode VARCHAR(100)
);
INSERT INTO vault_layer_purpose (entity, stores, update_mode) VALUES
  ('Hub', 'Business Keys', 'Insert Only'),
  ('Link', 'Relationships', 'Insert Only'),
  ('Satellite', 'History + HashDiff', 'Insert Only');
