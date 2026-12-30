-- ============================================================================
-- File: sql/02_building_blocks_and_joins.sql
-- Topic: SQL Execution Order, Core Building Blocks, Joins & First 2 Patterns
-- Schema: practice_lab (users, orders)
-- ============================================================================
-- Execution Order Mental Model:
-- FROM / JOIN -> WHERE (filter raw rows) -> GROUP BY -> HAVING (filter buckets) -> SELECT -> ORDER BY
-- Q1: Core Building Blocks (WHERE vs GROUP BY vs HAVING)
-- Task: Find each user_id and their total completed order amount, only for
--       users whose total completed spend is greater than 1500.
SELECT
user_id,
SUM(amount) AS total_sum
FROM orders
WHERE status = 'completed'
GROUP BY user_id
HAVING SUM(amount) > 1500;
-- Q2: Multi-Clause Execution Order (WHERE + GROUP BY + HAVING + ORDER BY)
-- Task: Find user_id, total number of orders (all statuses), and average order
--       amount for every user with at least 2 orders in 2026, sorted highest
--       average to lowest.
SELECT
user_id,
COUNT(order_id) AS no_of_orders,
AVG(amount) AS average_amount
FROM orders
WHERE order_date >= '2026-01-01'
AND order_date <= '2026-12-31'
GROUP BY user_id
HAVING COUNT(order_id) >= 2
ORDER BY average_amount DESC;
-- Q3: Joins & Avoiding the LEFT JOIN + WHERE Trap
-- Task: Show every user's user_name and their total completed order amount
--       (show 0 instead of NULL if a user has no completed orders).
-- Note: Filtering status = 'completed' inside ON preserves unmatched left rows.
SELECT
u.user_id,
u.user_name,
COALESCE(SUM(o.amount), 0) AS total_sum
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
AND o.status = 'completed'
GROUP BY u.user_id, u.user_name;
-- Q4: Pattern 1 — LEFT JOIN + IS NULL (Finding Missing Records)
-- Task: Find the user_name and city of every user who has never placed any
--       order at all.
SELECT
u.user_name,
u.city
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE o.user_id IS NULL;
-- Q5: Pattern 2 — Conditional Aggregation (CASE WHEN inside SUM)
-- Task: In a single table scan, show each user_id's count of completed,
--       cancelled, and pending orders.
SELECT
user_id,
SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_orders,
SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
SUM(CASE WHEN status = 'pending'   THEN 1 ELSE 0 END) AS pending_orders
FROM orders
GROUP BY user_id;