# Chapter 03: ETL vs. ELT: How Modern Pipelines Evolved

- **Playlist:** Data Warehousing Playlist
- **Module / Stage:** Phase 1 · Zero-to-Basics
- **Level:** Beginner
- **Core Concepts:** Step-by-step comparison of traditional Informatica ETL vs cloud Snowflake + dbt ELT with simple everyday analogies.
- **Estimated Duration:** 12:48
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `02:20` — **Scene 2: Core Concept & Mental Model**
- `03:54` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:41` — **Scene 4: Row-by-Row Visual Trace**
- `07:18` — **Scene 5: Engine Internals & Edge Cases**
- `08:33` — **Scene 6: Real-World Business Workflow**
- `09:54` — **Scene 7: Common Mistakes & Best Practices**
- `11:09` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- ETL transforms data in transit on servers like Informatica before writing to the warehouse
- ELT loads raw files into cloud warehouses like Snowflake first and transforms using SQL/dbt
- ETL shines for strict PII masking before storage; ELT shines for elastic cloud SQL scale
- Both approaches still enforce testing, deduplication, and clean data modeling

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Data Warehousing playlist, our next chapter is Chapter 3—ETL vs. ELT: How Modern Pipelines Evolved. Under this chapter, we are covering 4 key sections: Extract raw rows from CRM, ERP & databases, ETL transforms on a dedicated server before loading, ELT loads raw tables first then transforms via SQL, Choose based on cloud compute, compliance & team skills. And Today's topic is: ETL vs. ELT: How Modern Pipelines Evolved. Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about washing and cutting vegetables at home before entering a small kitchen (ETL) vs. bringing groceries into a giant commercial kitchen and prepping inside (ELT). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Deciding when to transform data on an external ETL server like Informatica versus transforming inside a cloud warehouse like Snowflake with dbt. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called Raw Store Events, containing row 1 with id 1 and raw_amt 8300, row 2 with id 2 and raw_amt 100, row 3 with id 3 and raw_amt NULL. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 10 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using ETL vs. ELT: How Modern Pipelines Evolved in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for ETL vs. ELT: How Modern Pipelines Evolved. Look carefully at our whiteboard diagram. On the left side is our source dataset, Raw Store Events, organized cleanly with columns id, raw_amt, curr. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: Extract raw rows from CRM, ERP & databases; then ETL transforms on a dedicated server before loading; then ELT loads raw tables first then transforms via SQL; then Choose based on cloud compute, compliance & team skills. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for ETL vs. ELT: How Modern Pipelines Evolved. Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled ETL vs ELT Flow. Reading this from top to bottom: -- ETL: Extract -> Informatica -> Load -- ELT: Extract -> Load Raw -> SQL/dbt SELECT id, COALESCE(raw_amt,0) AS amt FROM raw_events;. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: Extract raw rows from CRM, ERP & databases. Step 2: ETL transforms on a dedicated server before loading. Step 3: ELT loads raw tables first then transforms via SQL. Step 4: Choose based on cloud compute, compliance & team skills. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 3. Let us trace the transformation row by row so you can see with your own eyes how Raw Store Events turns into Unified Clean Table. On the left side of the whiteboard is our starting table containing row 1 with id 1 and raw_amt 8300, row 2 with id 2 and raw_amt 100, row 3 with id 3 and raw_amt NULL. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: Unified Clean Table now shows row 1 with id 1 and usd_amt 100.00, row 2 with id 2 and usd_amt 100.00, row 3 with id 3 and usd_amt 0.00. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand ETL vs. ELT: How Modern Pipelines Evolved.

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during ETL vs. ELT: How Modern Pipelines Evolved. Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put ETL vs. ELT: How Modern Pipelines Evolved to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: -- ETL: Extract -> Informatica -> Load -- ELT: Extract -> Load Raw -> SQL/dbt SELECT id, COALESCE(raw_amt,0) AS amt FROM raw_events;. Follow the pipeline from left to right. Raw operational tables enter on the left, our ETL vs. ELT step transforms and validates the records in the middle, and the clean Unified Clean Table feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 3, let us examine the biggest mistake beginners make with ETL vs. ELT: How Modern Pipelines Evolved—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Thinking ELT means dumping dirty unvalidated data straight into executive dashboards. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Even in ELT, separate raw landing schemas from tested Silver and Gold SQL models. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 3: ETL vs. ELT: How Modern Pipelines Evolved. First, ETL transforms data in transit on servers like Informatica before writing to the warehouse. Second, ELT loads raw files into cloud warehouses like Snowflake first and transforms using SQL/dbt. Third, ETL shines for strict PII masking before storage; ELT shines for elastic cloud SQL scale. And fourth, Both approaches still enforce testing, deduplication, and clean data modeling. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 4, we will build directly on this foundation to explore Data Warehouse vs. Data Lake vs. Lakehouse. If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
