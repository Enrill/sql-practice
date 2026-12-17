-- LeetCode 1045. Customers Who Bought All Products (Medium)
-- https://leetcode.com/problems/customers-who-bought-all-products/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: 서브쿼리, GROUP BY·집계, HAVING

# Write your MySQL query statement below

SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(*) FROM Product)
