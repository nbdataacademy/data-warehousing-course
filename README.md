# Data Warehousing Full Course (26 Chapters)

[![YouTube](https://img.shields.io/badge/YOUTUBE-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@nbdataacademy)
[![Website](https://img.shields.io/badge/NBDATAACADEMY.COM-0F172A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://nbdataacademy.com)
[![Topmate](https://img.shields.io/badge/1:1_MENTORSHIP-059669?style=for-the-badge&logo=googlemeet&logoColor=white)](https://topmate.io/nagendrababu_lakavathu)
[![License: MIT](https://img.shields.io/badge/LICENSE-MIT-10B981?style=for-the-badge)](LICENSE)

The complete materials for the **26-Chapter Data Warehousing Full Course (~26 Hours)** on **NB Data Academy**: the 597-row enterprise Data Warehouse DDL/DML database, every SQL modeling and ETL/ELT script across all 26 chapters, editable Excalidraw architecture blueprints, study notes, and two full E2E case studies (E-Commerce DWH & Fintech Loan DWH).

⭐ **If this course helps you, star the repository so other learners can find it too.**

**New here?** Start with [`00_setup/00_dwh_complete_ddl_dml_597_rows.sql`](./00_setup/00_dwh_complete_ddl_dml_597_rows.sql) to provision the complete 597-row source OLTP, staging, dimension, and fact tables used across all 26 chapters.

```text
data-warehousing-course/
├── 00_setup/
│   └── 00_dwh_complete_ddl_dml_597_rows.sql                      Complete 597-row DWH DDL & INSERT setup script
├── 01_docs&scripts/
│   ├── 00-Video-00-Data-Warehousing-Playlist-Overview-and-26-Chapter-Roadmap/
│   │   ├── excalidraw/                                           26-chapter roadmap & 4-phase architecture diagrams
│   │   ├── chapter-00-notes.md                                   Course roadmap notes
│   │   └── chapter-00-youtube-description.txt                    Video overview & chapter timestamps
│   ├── 01-Chapter-01-Why-Data-Warehouses-Exist-OLTP-vs-OLAP/
│   │   ├── excalidraw/                                           Editable Excalidraw scene diagrams
│   │   ├── scripts/                                              Runnable .sql scripts for the lesson
│   │   ├── chapter-01-notes.md                                   Structured study notes
│   │   └── chapter-01-youtube-description.txt                    YouTube description & timestamps
│   ├── 02-Chapter-02-Core-Components-of-a-Data-Warehouse/
│   │   ...
│   └── 26-Chapter-26-Connecting-DWH-to-Informatica-SQL-Snowflake-and-dbt/
├── 02_manifest/
│   └── playlist-manifest.json                                    Complete 26-chapter metadata & asset index
├── LICENSE
└── README.md
```

Every chapter folder (`01` through `26`) inside [`01_docs&scripts`](./01_docs%26scripts) provides a self-contained learning bundle (`excalidraw/`, `scripts/`, `chapter-XX-notes.md`, and `chapter-XX-youtube-description.txt`).

<details open>
<summary><b>📚 The 26 Chapters: exact folders, scripts, notes, and Excalidraw diagrams</b></summary>

| Chapter | Topic | Folder |
| :--- | :--- | :--- |
| **Setup** | DWH Setup Script (`00_dwh_complete_ddl_dml_597_rows.sql`) | [`00_setup`](./00_setup) |
| **00** | Data Warehousing Playlist Overview & 26-Chapter Roadmap | [`00-Video-00-Data-Warehousing-Playlist-Overview-and-26-Chapter-Roadmap`](./01_docs%26scripts/00-Video-00-Data-Warehousing-Playlist-Overview-and-26-Chapter-Roadmap) |
| **01** | Why Data Warehouses Exist: OLTP vs. OLAP | [`01-Chapter-01-Why-Data-Warehouses-Exist-OLTP-vs-OLAP`](./01_docs%26scripts/01-Chapter-01-Why-Data-Warehouses-Exist-OLTP-vs-OLAP) |
| **02** | Core Components of a Data Warehouse | [`02-Chapter-02-Core-Components-of-a-Data-Warehouse`](./01_docs%26scripts/02-Chapter-02-Core-Components-of-a-Data-Warehouse) |
| **03** | ETL vs. ELT: How Modern Pipelines Evolved | [`03-Chapter-03-ETL-vs-ELT-How-Modern-Pipelines-Evolved`](./01_docs%26scripts/03-Chapter-03-ETL-vs-ELT-How-Modern-Pipelines-Evolved) |
| **04** | Data Warehouse vs. Data Lake vs. Lakehouse | [`04-Chapter-04-Data-Warehouse-vs-Data-Lake-vs-Lakehouse`](./01_docs%26scripts/04-Chapter-04-Data-Warehouse-vs-Data-Lake-vs-Lakehouse) |
| **05** | Kimball vs. Inmon: Top-Down vs. Bottom-Up | [`05-Chapter-05-Kimball-vs-Inmon-Top-Down-vs-Bottom-Up`](./01_docs%26scripts/05-Chapter-05-Kimball-vs-Inmon-Top-Down-vs-Bottom-Up) |
| **06** | Dimensional Modeling Fundamentals | [`06-Chapter-06-Dimensional-Modeling-Fundamentals`](./01_docs%26scripts/06-Chapter-06-Dimensional-Modeling-Fundamentals) |
| **07** | Fact Tables Deep Dive | [`07-Chapter-07-Fact-Tables-Deep-Dive`](./01_docs%26scripts/07-Chapter-07-Fact-Tables-Deep-Dive) |
| **08** | Dimension Tables & Surrogate Keys | [`08-Chapter-08-Dimension-Tables-and-Surrogate-Keys`](./01_docs%26scripts/08-Chapter-08-Dimension-Tables-and-Surrogate-Keys) |
| **09** | Star Schema vs. Snowflake Schema | [`09-Chapter-09-Star-Schema-vs-Snowflake-Schema`](./01_docs%26scripts/09-Chapter-09-Star-Schema-vs-Snowflake-Schema) |
| **10** | Fact Constellation (Galaxy Schema) | [`10-Chapter-10-Fact-Constellation-Galaxy-Schema`](./01_docs%26scripts/10-Chapter-10-Fact-Constellation-Galaxy-Schema) |
| **11** | Slowly Changing Dimensions (SCD Type 0, 1, 2) | [`11-Chapter-11-Slowly-Changing-Dimensions-SCD-Type-0-1-2`](./01_docs%26scripts/11-Chapter-11-Slowly-Changing-Dimensions-SCD-Type-0-1-2) |
| **12** | Advanced SCDs: Type 3, 4, 6 & Hybrid | [`12-Chapter-12-Advanced-SCDs-Type-3-4-6-Hybrid`](./01_docs%26scripts/12-Chapter-12-Advanced-SCDs-Type-3-4-6-Hybrid) |
| **13** | Data Vault 2.0 Architecture: Enterprise Scale | [`13-Chapter-13-Data-Vault-2-0-Architecture-Enterprise-Scale`](./01_docs%26scripts/13-Chapter-13-Data-Vault-2-0-Architecture-Enterprise-Scale) |
| **14** | Data Extraction & Change Data Capture (CDC) | [`14-Chapter-14-Data-Extraction-and-Change-Data-Capture-CDC`](./01_docs%26scripts/14-Chapter-14-Data-Extraction-and-Change-Data-Capture-CDC) |
| **15** | Data Staging, Cleansing & Standardization | [`15-Chapter-15-Data-Staging-Cleansing-and-Standardization`](./01_docs%26scripts/15-Chapter-15-Data-Staging-Cleansing-and-Standardization) |
| **16** | Data Loading Strategies: Truncate, Merge, Append | [`16-Chapter-16-Data-Loading-Strategies-Truncate-Merge-Append`](./01_docs%26scripts/16-Chapter-16-Data-Loading-Strategies-Truncate-Merge-Append) |
| **17** | Columnar vs. Row-Oriented Storage Internals | [`17-Chapter-17-Columnar-vs-Row-Oriented-Storage-Internals`](./01_docs%26scripts/17-Chapter-17-Columnar-vs-Row-Oriented-Storage-Internals) |
| **18** | Partitioning, Clustering & Indexing | [`18-Chapter-18-Partitioning-Clustering-and-Indexing`](./01_docs%26scripts/18-Chapter-18-Partitioning-Clustering-and-Indexing) |
| **19** | OLAP Operations & Multi-Dimensional Cubes | [`19-Chapter-19-OLAP-Operations-and-Multi-Dimensional-Cubes`](./01_docs%26scripts/19-Chapter-19-OLAP-Operations-and-Multi-Dimensional-Cubes) |
| **20** | Materialized Views, Aggregations & Caching | [`20-Chapter-20-Materialized-Views-Aggregations-and-Caching`](./01_docs%26scripts/20-Chapter-20-Materialized-Views-Aggregations-and-Caching) |
| **21** | Metadata Management & Data Lineage | [`21-Chapter-21-Metadata-Management-and-Data-Lineage`](./01_docs%26scripts/21-Chapter-21-Metadata-Management-and-Data-Lineage) |
| **22** | Data Quality, Validation & Reconciliation | [`22-Chapter-22-Data-Quality-Validation-and-Reconciliation`](./01_docs%26scripts/22-Chapter-22-Data-Quality-Validation-and-Reconciliation) |
| **23** | Data Governance, Security & Compliance | [`23-Chapter-23-Data-Governance-Security-and-Compliance`](./01_docs%26scripts/23-Chapter-23-Data-Governance-Security-and-Compliance) |
| **24** | End-to-End Case Study 1: E-Commerce DWH | [`24-Chapter-24-End-to-End-Case-Study-1-E-Commerce-DWH`](./01_docs%26scripts/24-Chapter-24-End-to-End-Case-Study-1-E-Commerce-DWH) |
| **25** | End-to-End Case Study 2: Fintech Loan DWH | [`25-Chapter-25-End-to-End-Case-Study-2-Fintech-Loan-DWH`](./01_docs%26scripts/25-Chapter-25-End-to-End-Case-Study-2-Fintech-Loan-DWH) |
| **26** | Connecting DWH to Informatica, SQL, Snowflake & dbt | [`26-Chapter-26-Connecting-DWH-to-Informatica-SQL-Snowflake-and-dbt`](./01_docs%26scripts/26-Chapter-26-Connecting-DWH-to-Informatica-SQL-Snowflake-and-dbt) |

</details>

---

## 🎓 Learn with me

Watch free step-by-step courses on YouTube, or book structured training, mock interviews, and 1-on-1 mentorship on Topmate and my Academy.

| Course | YouTube | NB Data Academy | 1:1 Mentorship & Training |
| :--- | :--- | :--- | :--- |
| **Data Warehousing** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Data Engineering Career Guidance](https://topmate.io/nagendrababu_lakavathu) |
| **SQL** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [SQL Training & Mock Interviews](https://topmate.io/nagendrababu_lakavathu) |
| **Snowflake** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Snowflake Training & Mentorship](https://topmate.io/nagendrababu_lakavathu) |

## 🏗️ The Data Warehousing Case Studies

| Case Study | Chapter | Materials |
| :--- | :--- | :--- |
| **End-to-End Case Study 1: E-Commerce DWH** | Chapter 24 | [`chapter-24-scripts.sql`](./01_docs%26scripts/24-Chapter-24-End-to-End-Case-Study-1-E-Commerce-DWH/scripts/chapter-24-scripts.sql) |
| **End-to-End Case Study 2: Fintech Loan DWH** | Chapter 25 | [`chapter-25-scripts.sql`](./01_docs%26scripts/25-Chapter-25-End-to-End-Case-Study-2-Fintech-Loan-DWH/scripts/chapter-25-scripts.sql) |
| **Enterprise Integration: Informatica, SQL, Snowflake & dbt** | Chapter 26 | [`chapter-26-scripts.sql`](./01_docs%26scripts/26-Chapter-26-Connecting-DWH-to-Informatica-SQL-Snowflake-and-dbt/scripts/chapter-26-scripts.sql) |

## 🤝 Connect

[![LinkedIn](https://img.shields.io/badge/LINKEDIN-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/nagendrababu-lakavathu/)
[![Instagram](https://img.shields.io/badge/INSTAGRAM-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://instagram.com/nbdataacademy)
[![Topmate](https://img.shields.io/badge/TOPMATE-059669?style=for-the-badge&logo=googlecalendar&logoColor=white)](https://topmate.io/nagendrababu_lakavathu)
[![Website](https://img.shields.io/badge/WEBSITE-0F172A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://nbdataacademy.com)

## 🛡️ License

[MIT](LICENSE). Use it, change it, share it, with attribution.

## 🌟 About me

Hi, I'm **Nagendrababu Lakavathu**. I am a Data Engineer specializing in Snowflake, SQL, dbt, and enterprise Data Warehousing. Through **NB Data Academy**, I teach data engineering and analytics visually, step by step, from zero to production.