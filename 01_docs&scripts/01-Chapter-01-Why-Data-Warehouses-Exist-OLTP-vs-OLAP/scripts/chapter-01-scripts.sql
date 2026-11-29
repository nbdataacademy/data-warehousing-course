-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 01: Why Data Warehouses Exist (OLTP vs. OLAP)
-- Module: Phase 1 · Zero-to-Basics | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS customers_table (
  id INT,
  name VARCHAR(100),
  country VARCHAR(100),
  score INT
);
INSERT INTO customers_table (id, name, country, score) VALUES
  (1, 'Maria', 'Germany', 350),
  (2, 'John', 'USA', 900),
  (3, 'Georg', 'UK', 750),
  (4, 'Martin', 'Germany', 500),
  (5, 'Peter', 'USA', 0);

CREATE TABLE IF NOT EXISTS customers (
  id INT,
  name VARCHAR(100),
  country VARCHAR(100)
);
INSERT INTO customers (id, name, country) VALUES
  (1, 'Maria', 'DE'),
  (2, 'John', 'USA'),
  (3, 'Georg', 'UK');

CREATE TABLE IF NOT EXISTS addresses (
  cust_id INT,
  city VARCHAR(100)
);
INSERT INTO addresses (cust_id, city) VALUES
  (1, 'Berlin'),
  (2, 'Austin'),
  (3, 'London');

CREATE TABLE IF NOT EXISTS reviews (
  cust_id INT,
  stars VARCHAR(100)
);
INSERT INTO reviews (cust_id, stars) VALUES
  (1, '5 ★'),
  (2, '4 ★'),
  (3, '5 ★');

CREATE TABLE IF NOT EXISTS orders (
  cust_id INT,
  total VARCHAR(100)
);
INSERT INTO orders (cust_id, total) VALUES
  (1, '$350'),
  (2, '$900'),
  (3, '$750');

CREATE TABLE IF NOT EXISTS all_customer_details_in_one_analytical_view (
  id INT,
  name VARCHAR(100),
  city VARCHAR(100),
  orders VARCHAR(100),
  stars VARCHAR(100)
);
INSERT INTO all_customer_details_in_one_analytical_view (id, name, city, orders, stars) VALUES
  (1, 'Maria', 'Berlin', '$350', '5 ★'),
  (2, 'John', 'Austin', '$900', '4 ★'),
  (3, 'Georg', 'London', '$750', '5 ★');

CREATE TABLE IF NOT EXISTS source_table (
  id INT,
  name VARCHAR(100),
  country VARCHAR(100),
  score INT
);
INSERT INTO source_table (id, name, country, score) VALUES
  (1, 'Maria', 'Germany', 350),
  (2, 'John', 'USA', 900),
  (3, 'Georg', 'UK', 750),
  (4, 'Martin', 'Germany', 500),
  (5, 'Peter', 'USA', 0);

CREATE TABLE IF NOT EXISTS sample_table (
  country VARCHAR(100),
  sum INT
);
INSERT INTO sample_table (country, sum) VALUES
  ('USA', 900);

-- SQL Scripts Used in Chapter 01

-- Script 1
SELECT country, SUM(score)
FROM 3_years_orders
GROUP BY country;

-- Script 2
SELECT COUNT(*) FROM Customers
WHERE Status = 'Active';

-- Script 3
SELECT Country, SUM(Score) AS total_score;
