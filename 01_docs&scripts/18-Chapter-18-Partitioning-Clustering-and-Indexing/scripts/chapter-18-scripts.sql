-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 18: Partitioning, Clustering & Indexing
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS sales_partitions (
  partition VARCHAR(100),
  date_range DATE,
  scanned VARCHAR(100)
);
INSERT INTO sales_partitions (partition, date_range, scanned) VALUES
  ('P_2024', '2024-01..12', 'SKIPPED'),
  ('P_2025', '2025-01..12', 'SKIPPED'),
  ('P_2026', '2026-01..12', 'SCANNED');

CREATE TABLE IF NOT EXISTS scan_cost_comparison (
  query VARCHAR(100),
  partitions_hit VARCHAR(100),
  cost VARCHAR(100)
);
INSERT INTO scan_cost_comparison (query, partitions_hit, cost) VALUES
  ('Unpartitioned', '36 months', 'High'),
  ('Partitioned', '1 month', '97% Lower');

-- SQL Scripts Used in Chapter 18

-- Script 1
SELECT region, SUM(sales)
FROM fact_sales
WHERE order_date >= '2026-01-01'
GROUP BY region; -- Prunes 2024 & 2025!;
