# Complete Beginner SQL Course (30 Chapters)

The complete materials for the **30-Chapter Beginner to Production SQL Course (\~30 Hours)** on **NB Data Academy**: the 205-row practice database (`Customers`, `Orders`, `Products`, `Employees`), every SQL script from all 30 chapters, editable Excalidraw whiteboard diagrams, study notes, and two end-to-end portfolio projects.

⭐ **If this course helps you, star the repository so other learners can find it too.**

**New here?** Start with [`_Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql`](./_Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql) to create `MyDatabase` and load all 4 linked course tables (`Customers`, `Orders`, `Products`, `Employees`) in PostgreSQL (pgAdmin) or SQL Server (SSMS).

```
sql-course/
├── _Database-Setup/
│   └── 00_mydatabase_complete_ddl_dml_205_rows.sql           Complete 205-row DDL & INSERT setup script
├── 00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours/
│   ├── excalidraw/                                           Playlist roadmap & structure diagrams
│   ├── chapter-00-notes.md                                   Course roadmap notes
│   └── chapter-00-youtube-description.txt                    Video overview & chapter timestamps
├── 01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero/
│   ├── excalidraw/                                           Editable Excalidraw scene diagrams
│   ├── scripts/                                              Runnable .sql scripts for the lesson
│   ├── chapter-01-notes.md                                   Structured study notes
│   └── chapter-01-youtube-description.txt                    YouTube description & timestamps
├── 02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases/
│   ...
├── 30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio/
├── playlist-manifest.json                                    Complete 30-chapter metadata & asset index
└── README.md

```

Every chapter folder (`01` through `30`) provides a self-contained learning bundle (`excalidraw/`, `scripts/`, `chapter-XX-notes.md`, and `chapter-XX-youtube-description.txt`) built around **`MyDatabase`**.

| Chapter | Topic | Folder | 
| ----- | ----- | ----- | 
| **Setup** | Database Setup Script (`00_mydatabase_complete_ddl_dml_205_rows.sql`) | [`_Database-Setup`](./_Database-Setup) | 
| **00** | SQL Course Tree Overview & 30-Chapter Roadmap (30 Hours) | [`00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours`](./00-Video-00-SQL-Course-Tree-Overview-and-30-Chapter-Roadmap-30-Hours) | 
| **01** | What Is SQL, Databases & Career Paths From Absolute Zero | [`01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero`](./01-Chapter-01-What-Is-SQL-Databases-and-Career-Paths-From-Absolute-Zero) | 
| **02** | SQL Environment Setup & Loading Practice Databases | [`02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases`](./02-Chapter-02-SQL-Environment-Setup-and-Loading-Practice-Databases) | 
| **03** | SELECT, FROM & Aliases: Reading Your First Tables | [`03-Chapter-03-SELECT-FROM-and-Aliases-Reading-Your-First-Tables`](./03-Chapter-03-SELECT-FROM-and-Aliases-Reading-Your-First-Tables) | 
| **04** | WHERE & ORDER BY: Filtering and Sorting Results | [`04-Chapter-04-WHERE-and-ORDER-BY-Filtering-and-Sorting-Results`](./04-Chapter-04-WHERE-and-ORDER-BY-Filtering-and-Sorting-Results) | 
| **05** | GROUP BY, HAVING, DISTINCT & TOP / LIMIT | [`05-Chapter-05-GROUP-BY-HAVING-DISTINCT-and-TOP-LIMIT`](./05-Chapter-05-GROUP-BY-HAVING-DISTINCT-and-TOP-LIMIT) | 
| **06** | SQL Coding Order vs. Execution Order & Practice Lab | [`06-Chapter-06-SQL-Coding-Order-vs-Execution-Order-and-Practice-Lab`](./06-Chapter-06-SQL-Coding-Order-vs-Execution-Order-and-Practice-Lab) | 
| **07** | DDL: Data Types, CREATE TABLE & Constraints | [`07-Chapter-07-DDL-Data-Types-CREATE-TABLE-and-Constraints`](./07-Chapter-07-DDL-Data-Types-CREATE-TABLE-and-Constraints) | 
| **08** | ALTER, DROP, TRUNCATE vs. DELETE: Evolving and Cleaning Tables | [`08-Chapter-08-ALTER-DROP-TRUNCATE-vs-DELETE-Evolving-and-Cleaning-Tables`](./08-Chapter-08-ALTER-DROP-TRUNCATE-vs-DELETE-Evolving-and-Cleaning-Tables) | 
| **09** | DML Mastery: INSERT, UPDATE, DELETE & Safe Transactions | [`09-Chapter-09-DML-Mastery-INSERT-UPDATE-DELETE-and-Safe-Transactions`](./09-Chapter-09-DML-Mastery-INSERT-UPDATE-DELETE-and-Safe-Transactions) | 
| **10** | Comparison & Logical Operators: AND, OR, NOT & Precedence | [`10-Chapter-10-Comparison-and-Logical-Operators-AND-OR-NOT-and-Precedence`](./10-Chapter-10-Comparison-and-Logical-Operators-AND-OR-NOT-and-Precedence) | 
| **11** | Range, List & Pattern Filters: BETWEEN, IN, NOT IN & LIKE | [`11-Chapter-11-Range-List-and-Pattern-Filters-BETWEEN-IN-NOT-IN-and-LIKE`](./11-Chapter-11-Range-List-and-Pattern-Filters-BETWEEN-IN-NOT-IN-and-LIKE) | 
| **12** | Keys, Relationships, INNER JOIN & LEFT JOIN | [`12-Chapter-12-Keys-Relationships-INNER-JOIN-and-LEFT-JOIN`](./12-Chapter-12-Keys-Relationships-INNER-JOIN-and-LEFT-JOIN) | 
| **13** | RIGHT JOIN, FULL OUTER JOIN & Anti Joins | [`13-Chapter-13-RIGHT-JOIN-FULL-OUTER-JOIN-and-Anti-Joins`](./13-Chapter-13-RIGHT-JOIN-FULL-OUTER-JOIN-and-Anti-Joins) | 
| **14** | CROSS JOIN, SELF JOIN & Multi-Table Joins (3+ Tables) | [`14-Chapter-14-CROSS-JOIN-SELF-JOIN-and-Multi-Table-Joins-3-and-Tables`](./14-Chapter-14-CROSS-JOIN-SELF-JOIN-and-Multi-Table-Joins-3-and-Tables) | 
| **15** | SET Operators: UNION, UNION ALL, EXCEPT, INTERSECT & Join Lab | [`15-Chapter-15-SET-Operators-UNION-UNION-ALL-EXCEPT-INTERSECT-and-Join-Lab`](./15-Chapter-15-SET-Operators-UNION-UNION-ALL-EXCEPT-INTERSECT-and-Join-Lab) | 
| **16** | String Functions: CONCAT, UPPER, LOWER, TRIM, SUBSTRING & REPLACE | [`16-Chapter-16-String-Functions-CONCAT-UPPER-LOWER-TRIM-SUBSTRING-and-REPLACE`](./16-Chapter-16-String-Functions-CONCAT-UPPER-LOWER-TRIM-SUBSTRING-and-REPLACE) | 
| **17** | Numeric, Date/Time Functions & Safe Type Conversion | [`17-Chapter-17-Numeric-Date-Time-Functions-and-Safe-Type-Conversion`](./17-Chapter-17-Numeric-Date-Time-Functions-and-Safe-Type-Conversion) | 
| **18** | NULL Mastery: Three-Valued Logic, IS NULL, COALESCE & NULLIF | [`18-Chapter-18-NULL-Mastery-Three-Valued-Logic-IS-NULL-COALESCE-and-NULLIF`](./18-Chapter-18-NULL-Mastery-Three-Valued-Logic-IS-NULL-COALESCE-and-NULLIF) | 
| **19** | CASE WHEN Statements: Conditional Columns, Buckets & Flags | [`19-Chapter-19-CASE-WHEN-Statements-Conditional-Columns-Buckets-and-Flags`](./19-Chapter-19-CASE-WHEN-Statements-Conditional-Columns-Buckets-and-Flags) | 
| **20** | Aggregate Functions: COUNT, SUM, AVG, MIN, MAX & NULL Rules | [`20-Chapter-20-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX-and-NULL-Rules`](./20-Chapter-20-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX-and-NULL-Rules) | 
| **21** | Window Functions Core: OVER, PARTITION BY & Frame Clauses | [`21-Chapter-21-Window-Functions-Core-OVER-PARTITION-BY-and-Frame-Clauses`](./21-Chapter-21-Window-Functions-Core-OVER-PARTITION-BY-and-Frame-Clauses) | 
| **22** | Window Aggregates & Ranking: Running Totals, ROW_NUMBER, RANK, DENSE_RANK | [`22-Chapter-22-Window-Aggregates-and-Ranking-Running-Totals-ROW-NUMBER-RANK-DENSE`](./22-Chapter-22-Window-Aggregates-and-Ranking-Running-Totals-ROW-NUMBER-RANK-DENSE) | 
| **23** | Window Value Functions: LAG, LEAD, FIRST_VALUE, LAST_VALUE & Lab | [`23-Chapter-23-Window-Value-Functions-LAG-LEAD-FIRST-VALUE-LAST-VALUE-and-Lab`](./23-Chapter-23-Window-Value-Functions-LAG-LEAD-FIRST-VALUE-LAST-VALUE-and-Lab) | 
| **24** | Subqueries: Scalar, Multi-Row, FROM Derived Tables & EXISTS | [`24-Chapter-24-Subqueries-Scalar-Multi-Row-FROM-Derived-Tables-and-EXISTS`](./24-Chapter-24-Subqueries-Scalar-Multi-Row-FROM-Derived-Tables-and-EXISTS) | 
| **25** | Common Table Expressions (CTEs), Chained Pipelines & Recursive CTEs | [`25-Chapter-25-Common-Table-Expressions-CTEs-Chained-Pipelines-and-Recursive-CTEs`](./25-Chapter-25-Common-Table-Expressions-CTEs-Chained-Pipelines-and-Recursive-CTEs) | 
| **26** | Views, CTAS, Temp Tables, Stored Procedures & Triggers | [`26-Chapter-26-Views-CTAS-Temp-Tables-Stored-Procedures-and-Triggers`](./26-Chapter-26-Views-CTAS-Temp-Tables-Stored-Procedures-and-Triggers) | 
| **27** | Storage Pages, Indexes, Execution Plans, Partitions & SARGable Tuning | [`27-Chapter-27-Storage-Pages-Indexes-Execution-Plans-Partitions-and-SARGable-Tuning`](./27-Chapter-27-Storage-Pages-Indexes-Execution-Plans-Partitions-and-SARGable-Tuning) | 
| **28** | AI & SQL Workflow: Prompting, Debugging, Translating & Tuning | [`28-Chapter-28-AI-and-SQL-Workflow-Prompting-Debugging-Translating-and-Tuning`](./28-Chapter-28-AI-and-SQL-Workflow-Prompting-Debugging-Translating-and-Tuning) | 
| **29** | E2E Data Warehouse Project: Bronze, Silver & Gold Star Schema | [`29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema`](./29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema) | 
| **30** | E2E Exploratory & Advanced Analytics Project & Portfolio | [`30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio`](./30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio) | 

## 🎓 Learn with me

Watch free step-by-step courses on YouTube, or book structured training, mock interviews, and 1-on-1 mentorship on Topmate and my Academy.

| Course | YouTube | NB Data Academy | 1:1 Mentorship & Training | 
| ----- | ----- | ----- | ----- | 
| **SQL** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [SQL Training & Mock Interviews](https://topmate.io/nagendrababu_lakavathu) | 
| **Snowflake** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Snowflake Training & Mentorship](https://topmate.io/nagendrababu_lakavathu) | 
| **Data Warehousing** | [Playlist](https://www.youtube.com/@nbdataacademy) | [Course Roadmap](https://nbdataacademy.com) | [Data Engineering Career Guidance](https://topmate.io/nagendrababu_lakavathu) | 

## 🏗️ The SQL Projects

| Project | Chapter | Materials | 
| ----- | ----- | ----- | 
| **E2E Data Warehouse Project (Bronze, Silver & Gold Star Schema)** | Chapter 29 | [`chapter-29-scripts.sql`](./29-Chapter-29-E2E-Data-Warehouse-Project-Bronze-Silver-and-Gold-Star-Schema/scripts/chapter-29-scripts.sql) | 
| **E2E Exploratory & Advanced Analytics Project & Portfolio** | Chapter 30 | [`chapter-30-scripts.sql`](./30-Chapter-30-E2E-Exploratory-and-Advanced-Analytics-Project-and-Portfolio/scripts/chapter-30-scripts.sql) | 

## 🤝 Connect

## 🛡️ License

[MIT](LICENSE). Use it, change it, share it, with attribution.

## 🌟 About me

Hi, I'm **Nagendrababu Lakavathu**. I am a Data Engineer specializing in Snowflake, SQL, dbt, and enterprise Data Warehousing. Through **NB Data Academy**, I teach data engineering and analytics visually, step by step, from zero to production.