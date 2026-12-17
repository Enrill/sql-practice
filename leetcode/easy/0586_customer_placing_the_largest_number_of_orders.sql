-- LeetCode 586. Customer Placing the Largest Number of Orders (Easy)
-- https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: GROUP BY·집계

SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(customer_number) DESC
LIMIT 1;
