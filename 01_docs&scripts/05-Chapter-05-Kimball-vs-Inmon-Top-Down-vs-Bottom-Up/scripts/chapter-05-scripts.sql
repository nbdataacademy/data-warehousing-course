-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 05: Kimball vs. Inmon: Top-Down vs. Bottom-Up
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS business_needs (
  goal VARCHAR(100),
  timeline VARCHAR(100),
  model VARCHAR(100)
);
INSERT INTO business_needs (goal, timeline, model) VALUES
  ('Quick Sales BI', '4 weeks', 'Kimball'),
  ('Global 3NF Hub', '9 months', 'Inmon'),
  ('Enterprise Mix', 'Hybrid', 'Bus Matrix');

CREATE TABLE IF NOT EXISTS methodology_comparison (
  approach VARCHAR(100),
  speed VARCHAR(100),
  bi_joins VARCHAR(100)
);
INSERT INTO methodology_comparison (approach, speed, bi_joins) VALUES
  ('Kimball', 'Fast Delivery', 'Simple Star'),
  ('Inmon', 'Longer Setup', 'Marts Needed'),
  ('Hybrid', 'Balanced', 'Clean Gold');
