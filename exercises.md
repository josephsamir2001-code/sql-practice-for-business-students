# Exercises

All exercises use the fictional company **Hofer Office Supplies GmbH**.
Each question is a real business question. Try to write the query yourself first.
Solutions are in [`solutions.sql`](solutions.sql).

**Useful formulas**
- Revenue (Umsatz) = `quantity * unit_price`
- Cost (Kosten) = `quantity * unit_cost`
- Profit (Gewinn) = Revenue − Cost
- Cancelled orders do **not** count as revenue.

---

## Level 1: Basics (SELECT, WHERE, ORDER BY)

1. Show all customers from **Germany**.
2. Show all products that cost **more than 40 EUR**, most expensive first.
3. Which customers are in the **B2B** segment? Show only `company_name` and `city`.
4. Show all orders that were **cancelled**.

## Level 2: Aggregation (COUNT, SUM, AVG, GROUP BY)

5. How many customers do we have **per country**?
6. What is the **average selling price** per product category?
7. How many orders have each **status** (delivered, shipped, cancelled)?
8. For each product, what is the **profit margin in %**?
   Formula: `(unit_price - unit_cost) / unit_price * 100`

## Level 3: JOINs

9. Show every order with the **customer name** and the **order date**.
10. What is the **total revenue per order**? (Ignore cancelled orders.)
11. What is the **total revenue per customer**? Who is our best customer?
12. Which **product category** brings the most revenue?

## Level 4: Business analysis

13. What is the **total profit** of the company (without cancelled orders)?
14. Which customers have **never placed an order**?
15. What is the **revenue per month** in 2026?
16. Compare **B2B vs. B2C**: number of orders and total revenue.

## Level 5: Advanced (subqueries, window functions)

17. Which products are sold at a price **above the average price**?
18. **Rank** customers by revenue (1 = best) using a window function.
19. What **share (%)** of total revenue does each category have?
20. Which customers ordered **more than once**, and how many days were between their first and last order?
    (Hint: date functions differ between databases. The solution uses SQLite's `julianday`.)
