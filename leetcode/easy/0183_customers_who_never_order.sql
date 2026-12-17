-- LeetCode 183. Customers Who Never Order (Easy)
-- https://leetcode.com/problems/customers-who-never-order/
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN

SELECT c.name AS Customers
FROM Customers AS c
    LEFT JOIN Orders AS o ON c.id = o.customerId
WHERE o.customerId IS NULL
