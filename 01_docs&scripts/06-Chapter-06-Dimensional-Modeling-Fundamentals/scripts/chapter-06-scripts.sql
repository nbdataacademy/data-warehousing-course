-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 06: Dimensional Modeling Fundamentals
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS raw_order_receipt (
  ord INT,
  cust VARCHAR(100),
  item VARCHAR(100),
  qty INT,
  amt INT
);
INSERT INTO raw_order_receipt (ord, cust, item, qty, amt) VALUES
  (501, 'Kiran', 'Laptop', 1, 900),
  (501, 'Kiran', 'Mouse', 2, 40),
  (502, 'Meera', 'Desk', 1, 350);

CREATE TABLE IF NOT EXISTS modeled_fact_grain (
  ord_id INT,
  line INT,
  prod_sk VARCHAR(100),
  qty INT,
  amt INT
);
INSERT INTO modeled_fact_grain (ord_id, line, prod_sk, qty, amt) VALUES
  (501, 1, 'P-10', 1, 900),
  (501, 2, 'P-22', 2, 40),
  (502, 1, 'P-35', 1, 350);
