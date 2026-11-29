-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 20: Materialized Views, Aggregations & Caching
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_vs_pre_aggregated (
  source VARCHAR(100),
  rows_scanned VARCHAR(100),
  latency VARCHAR(100)
);
INSERT INTO raw_vs_pre_aggregated (source, rows_scanned, latency) VALUES
  ('50M Fact Join', '50,000,000', '14.2s'),
  ('Mat. View', '365 daily', '0.08s'),
  ('Result Cache', '0 rows', '0.02s');

CREATE TABLE IF NOT EXISTS caching_tier_speed (
  layer VARCHAR(100),
  cost VARCHAR(100),
  speed VARCHAR(100)
);
INSERT INTO caching_tier_speed (layer, cost, speed) VALUES
  ('Result Cache', 'Free', 'Instant'),
  ('Mat. View', 'Low', '< 100ms');

-- SQL Scripts Used in Chapter 20

-- Script 1
CREATE MATERIALIZED VIEW mv_daily_sales AS
SELECT order_date, region_sk, SUM(amount) total
FROM fact_sales
GROUP BY order_date, region_sk;
