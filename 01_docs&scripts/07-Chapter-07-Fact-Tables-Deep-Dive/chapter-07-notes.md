# Chapter 07: Fact Tables Deep Dive

- **Playlist:** Data Warehousing Playlist
- **Module / Stage:** Phase 2 · Core Modeling
- **Level:** Beginner
- **Core Concepts:** Transaction, Periodic Snapshot, and Accumulating Snapshot facts; Additive, Semi-Additive, Non-Additive measures with tables.
- **Estimated Duration:** 11:46
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `01:56` — **Scene 2: Core Concept & Mental Model**
- `03:24` — **Scene 3: Step-by-Step Syntax & Execution**
- `04:57` — **Scene 4: Row-by-Row Visual Trace**
- `06:33` — **Scene 5: Engine Internals & Edge Cases**
- `07:46` — **Scene 6: Real-World Business Workflow**
- `08:59` — **Scene 7: Common Mistakes & Best Practices**
- `10:13` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- Transaction facts record events; Periodic Snapshots record state at intervals; Accumulating Snapshots track workflows
- Additive measures sum across all dimensions; Semi-Additive measures cannot sum across Time
- Non-Additive ratios like margin % must be calculated from SUM(profit)/SUM(sales), never summed
- Factless fact tables capture events with no numeric amount, such as student attendance

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Data Warehousing playlist, our next chapter is Chapter 7—Fact Tables Deep Dive. Under this chapter, we are covering 4 key sections: Transaction, Periodic Snapshot, Accumulating Snapshot facts, Additive. And Today's topic is: Fact Tables Deep Dive. Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about a daily UPI passbook (Transaction Fact), a monthly bank statement balance (Periodic Snapshot), and a pizza delivery tracker from ordered to delivered (Accumulating Snapshot). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Selecting the right Fact table pattern and knowing why bank balances cannot simply be summed across days. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called Account Balances, containing row 1 with date Jan 01 and acct A-1, row 2 with date Jan 02 and acct A-1, row 3 with date Jan 03 and acct A-1. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 11 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using Fact Tables Deep Dive in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for Fact Tables Deep Dive. Look carefully at our whiteboard diagram. On the left side is our source dataset, Account Balances, organized cleanly with columns date, acct, balance. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: Transaction Fact: 1 row per individual event; then Periodic Snapshot: 1 row per fixed time interval; then Accumulating Snapshot: 1 row updated across milestones; then Classify measures: Additive, Semi-Additive, Non-Additive. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for Fact Tables Deep Dive. Look at the folded code sheet on the left side of our whiteboard, titled Measure Additivity Rules. Reading this from top to bottom: SUM(sales_amt)     -- Additive (OK all) AVG(acct_balance)  -- Semi-Additive (Time) SUM(margin_pct)    -- NON-Additive (ERROR!). Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: Transaction Fact: 1 row per individual event. Step 2: Periodic Snapshot: 1 row per fixed time interval. Step 3: Accumulating Snapshot: 1 row updated across milestones. Step 4: Classify measures: Additive, Semi-Additive, Non-Additive. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Take a moment to trace how each line inside the query sheet on the left maps directly to one of the yellow numbered steps on the right.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 7. Let us trace the transformation row by row so you can see with your own eyes how Account Balances turns into Fact Types Summary. On the left side of the whiteboard is our starting table containing row 1 with date Jan 01 and acct A-1, row 2 with date Jan 02 and acct A-1, row 3 with date Jan 03 and acct A-1. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: Fact Types Summary now shows row 1 with fact_type Transaction and row_meaning 1 event, row 2 with fact_type Periodic and row_meaning End of day/mo, row 3 with fact_type Accumulating and row_meaning Lifecycle. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand Fact Tables Deep Dive.

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during Fact Tables Deep Dive. Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put Fact Tables Deep Dive to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: SUM(sales_amt)     -- Additive (OK all) AVG(acct_balance)  -- Semi-Additive (Time) SUM(margin_pct)    -- NON-Additive (ERROR!). Follow the pipeline from left to right. Raw operational tables enter on the left, our Fact Tables Deep Dive step transforms and validates the records in the middle, and the clean Fact Types Summary feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 7, let us examine the biggest mistake beginners make with Fact Tables Deep Dive—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Running SUM(account_balance) across 30 days and reporting $30,000 when the customer only ever held $1,000. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Use AVG or last-day snapshot for Semi-Additive balances and recompute Non-Additive ratios from base totals. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 7: Fact Tables Deep Dive. First, Transaction facts record events; Periodic Snapshots record state at intervals; Accumulating Snapshots track workflows. Second, Additive measures sum across all dimensions; Semi-Additive measures cannot sum across Time. Third, Non-Additive ratios like margin % must be calculated from SUM(profit)/SUM(sales), never summed. And fourth, Factless fact tables capture events with no numeric amount, such as student attendance. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 8, we will build directly on this foundation to explore Dimension Tables & Surrogate Keys. If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
