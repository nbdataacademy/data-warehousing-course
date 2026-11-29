# Chapter 11: Slowly Changing Dimensions (SCD Type 0, 1, 2)

- **Playlist:** Data Warehousing Playlist
- **Module / Stage:** Phase 2 · Core Modeling
- **Level:** Intermediate
- **Core Concepts:** Tracking customer address history with start_date, end_date, and is_current flags using simple row-by-row examples.
- **Estimated Duration:** 12:31
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `02:05` — **Scene 2: Core Concept & Mental Model**
- `03:39` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:27` — **Scene 4: Row-by-Row Visual Trace**
- `06:53` — **Scene 5: Engine Internals & Edge Cases**
- `08:09` — **Scene 6: Real-World Business Workflow**
- `09:34` — **Scene 7: Common Mistakes & Best Practices**
- `10:52` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- SCD Type 0 leaves attributes immutable; Type 1 overwrites history in place
- SCD Type 2 preserves full history by expiring the previous version and inserting a new row
- Every SCD Type 2 version gets a unique Surrogate Key so Fact rows stay locked to the right era
- Query current snapshots quickly with WHERE is_current = 'Y'

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Data Warehousing playlist, our next chapter is Chapter 11—Slowly Changing Dimensions (SCD Type 0, 1, 2). Under this chapter, we are covering 3 key sections: Tracking customer address history with start_date, end_date, is_current flags using simple row-by-row examples. And Today's topic is: Slowly Changing Dimensions (SCD Type 0, 1, 2). Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about updating your home address on an app: do you ignore the change (Type 0), overwrite the old city forever (Type 1), or keep a dated timeline row of where you lived each year (Type 2)?. At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Preserving historical accuracy when a customer moves cities or a salesperson changes territory so past years stay truthful. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called dim_customer (Before), containing row 1 with sk 101 and id C1. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 12 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using Slowly Changing Dimensions (SCD Type 0, 1, 2) in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for Slowly Changing Dimensions (SCD Type 0, 1, 2). Look carefully at our whiteboard diagram. On the left side is our source dataset, dim_customer (Before), organized cleanly with columns sk, id, city, curr. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: Type 0: Keep original value fixed (Date of Birth); then Type 1: Overwrite old value (Fix spelling typo); then Type 2: Expire old row + Insert new active version; then Use effective_from, effective_to & is_current flags. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for Slowly Changing Dimensions (SCD Type 0, 1, 2). Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled SCD Type 2 Update Flow. Reading this from top to bottom: -- 1. Expire old row: UPDATE dim_customer SET end_dt=TODAY, is_curr='N' WHERE sk=101; -- 2. Insert new version: INSERT INTO dim_customer VALUES (102,'C1','Pune',TODAY,'9999-12-31','Y');. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: Type 0: Keep original value fixed (Date of Birth). Step 2: Type 1: Overwrite old value (Fix spelling typo). Step 3: Type 2: Expire old row + Insert new active version. Step 4: Use effective_from, effective_to & is_current flags. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 11. Let us trace the transformation row by row so you can see with your own eyes how dim_customer (Before) turns into dim_customer (SCD Type 2). On the left side of the whiteboard is our starting table containing row 1 with sk 101 and id C1. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: dim_customer (SCD Type 2) now shows row 1 with sk 101 and id C1, row 2 with sk 102 and id C1. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand Slowly Changing Dimensions (SCD Type 0, 1, 2).

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during Slowly Changing Dimensions (SCD Type 0, 1, 2). Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put Slowly Changing Dimensions (SCD Type 0, 1, 2) to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: -- 1. Expire old row: UPDATE dim_customer SET end_dt=TODAY, is_curr='N' WHERE sk=101; -- 2. Insert new version: INSERT INTO dim_customer VALUES (102,'C1','Pune',TODAY,'9999-12-31','Y');. Follow the pipeline from left to right. Raw operational tables enter on the left, our Slowly Changing Dimensions (SCD Type 0, 1, 2) step transforms and validates the records in the middle, and the clean dim_customer (SCD Type 2) feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 11, let us examine the biggest mistake beginners make with Slowly Changing Dimensions (SCD Type 0, 1, 2)—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Using SCD Type 1 overwrite on Customer City, accidentally reassigning 2024 Mumbai sales to Pune. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Use Type 1 for typo corrections and Type 2 with Surrogate Keys for business attributes needing history. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 11: Slowly Changing Dimensions (SCD Type 0, 1, 2). First, SCD Type 0 leaves attributes immutable; Type 1 overwrites history in place. Second, SCD Type 2 preserves full history by expiring the previous version and inserting a new row. Third, Every SCD Type 2 version gets a unique Surrogate Key so Fact rows stay locked to the right era. And fourth, Query current snapshots quickly with WHERE is_current = 'Y'. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 12, we will build directly on this foundation to explore Advanced SCDs (Type 3, 4, 6 Hybrid). If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
