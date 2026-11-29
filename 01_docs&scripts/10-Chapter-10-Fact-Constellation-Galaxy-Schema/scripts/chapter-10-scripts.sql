-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 10: Fact Constellation (Galaxy Schema)
-- Module: Phase 2 · Core Modeling | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS fact_sales (
  date_sk INT,
  prod_sk VARCHAR(100),
  sold_qty INT
);
INSERT INTO fact_sales (date_sk, prod_sk, sold_qty) VALUES
  (20260101, 'P1', 15),
  (20260102, 'P1', 0);

CREATE TABLE IF NOT EXISTS fact_inventory (
  date_sk INT,
  prod_sk VARCHAR(100),
  on_hand INT
);
INSERT INTO fact_inventory (date_sk, prod_sk, on_hand) VALUES
  (20260101, 'P1', 40),
  (20260102, 'P1', 0);

CREATE TABLE IF NOT EXISTS combined_sales_stock (
  product VARCHAR(100),
  sold_qty INT,
  min_stock VARCHAR(100)
);
INSERT INTO combined_sales_stock (product, sold_qty, min_stock) VALUES
  ('Laptop Pro', 15, '0 (Stockout)');

-- SQL Scripts Used in Chapter 10

-- Script 1
WITH s AS (SELECT prod_sk, SUM(sold_qty) qty FROM fact_sales GROUP BY 1),
     i AS (SELECT prod_sk, MIN(on_hand) stk FROM fact_inventory GROUP BY 1)
SELECT p.name, s.qty, i.stk
FROM dim_product p LEFT JOIN s ... LEFT JOIN i ...;
