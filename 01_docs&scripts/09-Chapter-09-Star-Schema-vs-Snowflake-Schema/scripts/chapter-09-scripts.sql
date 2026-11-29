-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 09: Star Schema vs. Snowflake Schema
-- Module: Phase 2 · Core Modeling | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS star_vs_snowflake_joins (
  schema VARCHAR(100),
  joins_needed VARCHAR(100),
  bi_speed VARCHAR(100)
);
INSERT INTO star_vs_snowflake_joins (schema, joins_needed, bi_speed) VALUES
  ('Star', '1 hop to Dim', 'Fastest'),
  ('Snowflake', '3-4 hops', 'Slower');

CREATE TABLE IF NOT EXISTS category_sales_output (
  category VARCHAR(100),
  total_sales INT
);
INSERT INTO category_sales_output (category, total_sales) VALUES
  ('Electronics', 45200),
  ('Furniture', 18900);

-- SQL Scripts Used in Chapter 09

-- Script 1
SELECT p.category, SUM(f.sales)
FROM fact_sales f
JOIN dim_product p
  ON f.product_sk = p.product_sk
GROUP BY p.category;
