-- ============================================================================
-- NB DATA ACADEMY — DATA WAREHOUSING PLAYLIST (PostgreSQL 16 / pgAdmin 4 · public & dwh schemas)
-- Chapter 26: Connecting DWH to Informatica, SQL, Snowflake & dbt
-- Module: Phase 4 · Production Mastery | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_dwh_complete_ddl_dml_597_rows.sql once
-- ============================================================================

-- Chapter Practice Tables (DDL & Sample DML)
CREATE TABLE IF NOT EXISTS modern_data_stack_map (
  layer VARCHAR(100),
  classic_tool VARCHAR(100),
  cloud_tool VARCHAR(100)
);
INSERT INTO modern_data_stack_map (layer, classic_tool, cloud_tool) VALUES
  ('Ingest', 'Informatica', 'IICS / Fivetran'),
  ('Storage', 'Oracle / Teradata', 'Snowflake'),
  ('Transform', 'Mappings / SQL', 'dbt + SQL');

-- SQL Scripts Used in Chapter 26

-- Script 1
1. DWH Modeling: Star Schema, SCD2, Grain
2. SQL Mastery: Joins, CTEs, Window, MERGE
3. ETL/ELT: Informatica IICS + dbt Core
4. Cloud DWH: Snowflake Micro-Partitions;
