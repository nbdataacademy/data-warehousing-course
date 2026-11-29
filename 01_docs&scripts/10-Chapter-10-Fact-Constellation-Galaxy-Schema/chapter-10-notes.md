# Chapter 10: Fact Constellation (Galaxy Schema)

- **Playlist:** Data Warehousing Playlist
- **Module / Stage:** Phase 2 · Core Modeling
- **Level:** Beginner
- **Core Concepts:** Connecting Sales, Inventory, and Shipping fact tables to shared dimensions cleanly.
- **Estimated Duration:** 12:12
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `01:52` — **Scene 2: Core Concept & Mental Model**
- `03:31` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:16` — **Scene 4: Row-by-Row Visual Trace**
- `06:43` — **Scene 5: Engine Internals & Edge Cases**
- `07:57` — **Scene 6: Real-World Business Workflow**
- `09:22` — **Scene 7: Common Mistakes & Best Practices**
- `10:36` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- A Fact Constellation (Galaxy Schema) links multiple Fact tables through shared Conformed Dimensions
- Never join two Fact tables directly row-to-row because different grains cause row explosion
- Use Drill-Across CTEs: aggregate each Fact table at the shared dimension level first
- Conformed dim_date and dim_product keep KPIs consistent across Sales, Inventory, and Shipping

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Data Warehousing playlist, our next chapter is Chapter 10—Fact Constellation (Galaxy Schema). Under this chapter, we are covering 3 key sections: Connecting Sales, Inventory, Shipping fact tables to shared dimensions cleanly. And Today's topic is: Fact Constellation (Galaxy Schema). Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about multiple train lines (Sales, Inventory, Shipping) all sharing the exact same central stations (Date, Product, Warehouse). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Connecting multiple Fact tables cleanly to ask cross-process questions like "Did stockouts hurt sales?" without joining Fact-to-Fact. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called fact_sales, containing row 1 with date_sk 20260101 and prod_sk P1, row 2 with date_sk 20260102 and prod_sk P1. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 10 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using Fact Constellation (Galaxy Schema) in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for Fact Constellation (Galaxy Schema). Look carefully at our whiteboard diagram. On the left side is our source dataset, fact_sales, organized cleanly with columns date_sk, prod_sk, sold_qty. Right beside it we also have a second dataset called fact_inventory with columns date_sk, prod_sk, on_hand. Notice how both tables represent separate real-world entities that we need to connect or compare without losing accuracy. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: Galaxy Schema combines multiple Fact tables; then Share Conformed Dimensions across every Fact table; then Never join Fact_Sales directly to Fact_Inventory; then Aggregate each Fact first, then Drill Across via Dim. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for Fact Constellation (Galaxy Schema). Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled Drill-Across Pattern. Reading this from top to bottom: WITH s AS (SELECT prod_sk, SUM(sold_qty) qty FROM fact_sales GROUP BY 1),      i AS (SELECT prod_sk, MIN(on_hand) stk FROM fact_inventory GROUP BY 1) SELECT p.name, s.qty, i.stk FROM dim_product p LEFT JOIN s ... LEFT JOIN i ...;. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: Galaxy Schema combines multiple Fact tables. Step 2: Share Conformed Dimensions across every Fact table. Step 3: Never join Fact_Sales directly to Fact_Inventory. Step 4: Aggregate each Fact first, then Drill Across via Dim. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 10. Let us trace the transformation row by row so you can see with your own eyes how fact_sales turns into Combined Sales + Stock. On the left side of the whiteboard is our starting table containing row 1 with date_sk 20260101 and prod_sk P1, row 2 with date_sk 20260102 and prod_sk P1. In the center we show our Venn join lens connecting fact_sales with fact_inventory on the matching key column. Watch which rows match cleanly and how any unmatched records behave. Now look at the green result grid on the right side with the green checkmark badge: Combined Sales + Stock now shows row 1 with product Laptop Pro and sold_qty 15. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand Fact Constellation (Galaxy Schema).

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during Fact Constellation (Galaxy Schema). Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put Fact Constellation (Galaxy Schema) to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: WITH s AS (SELECT prod_sk, SUM(sold_qty) qty FROM fact_sales GROUP BY 1),      i AS (SELECT prod_sk, MIN(on_hand) stk FROM fact_inventory GROUP BY 1) SELECT p.name, s.qty, i.stk FROM dim_product p LEFT JOIN s ... LEFT JOIN i ...;. Follow the pipeline from left to right. Raw operational tables enter on the left, our Fact Constellation (Galaxy Schema) step transforms and validates the records in the middle, and the clean Combined Sales + Stock feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 10, let us examine the biggest mistake beginners make with Fact Constellation (Galaxy Schema)—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Directly joining Fact_Sales to Fact_Inventory on Product_ID, creating a fan-out trap that multiplies totals. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Always aggregate each Fact separately by Conformed Dimensions and join on the shared Dimension keys. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 10: Fact Constellation (Galaxy Schema). First, A Fact Constellation (Galaxy Schema) links multiple Fact tables through shared Conformed Dimensions. Second, Never join two Fact tables directly row-to-row because different grains cause row explosion. Third, Use Drill-Across CTEs: aggregate each Fact table at the shared dimension level first. And fourth, Conformed dim_date and dim_product keep KPIs consistent across Sales, Inventory, and Shipping. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 11, we will build directly on this foundation to explore Slowly Changing Dimensions (SCD Type 0, 1, 2). If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
