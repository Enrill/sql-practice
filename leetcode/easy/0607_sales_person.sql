-- LeetCode 607. Sales Person (Easy)
-- https://leetcode.com/problems/sales-person/
-- 언어: MySQL · 풀이일: 2026-04-17 · 사용 개념: 서브쿼리, CTE

WITH red_company AS (
    SELECT com_id
    FROM Company
    WHERE name = 'RED'
), red_sales AS (
    SELECT DISTINCT sales_id
    FROM Orders
    WHERE com_id IN (SELECT com_id FROM red_company)
)
SELECT name
FROM SalesPerson
WHERE sales_id NOT IN (SELECT sales_id FROM red_sales);
