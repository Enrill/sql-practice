-- LeetCode 1084. Sales Analysis III (Easy)
-- https://leetcode.com/problems/sales-analysis-iii/
-- 언어: MySQL · 풀이일: 2026-05-17 · 사용 개념: JOIN, GROUP BY·집계, HAVING

# Write your MySQL query statement below

SELECT p.product_id
     , p.product_name
FROM Product AS p
INNER JOIN Sales AS s
    ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING MIN(s.sale_date) >= '2019-01-01'
   AND MAX(s.sale_date) <= '2019-03-31';
