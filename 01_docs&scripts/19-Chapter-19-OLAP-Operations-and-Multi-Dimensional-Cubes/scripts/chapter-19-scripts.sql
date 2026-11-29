-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 19: OLAP Operations & Multi-Dimensional Cubes
-- Module: Phase 3 · Intermediate Engineering | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS sales_cube_grid (
  year INT,
  region VARCHAR(100),
  cat VARCHAR(100),
  sales INT
);
INSERT INTO sales_cube_grid (year, region, cat, sales) VALUES
  (2026, 'South', 'Laptop', 5000),
  (2026, 'North', 'Phone', 3200),
  (2026, 'South', 'Phone', 2800);

CREATE TABLE IF NOT EXISTS rollup_summary_grid (
  region VARCHAR(100),
  cat VARCHAR(100),
  sum_sales INT
);
INSERT INTO rollup_summary_grid (region, cat, sum_sales) VALUES
  ('South', 'Laptop', 5000),
  ('South', 'ALL', 7800),
  ('ALL', 'ALL', 11000);

-- SQL Scripts Used in Chapter 19

-- Script 1
-- Roll-up & Subtotals in SQL:
SELECT region, cat, SUM(sales)
FROM fact_sales
GROUP BY ROLLUP(region, cat);
