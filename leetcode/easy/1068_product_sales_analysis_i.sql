-- LeetCode 1068. Product Sales Analysis I (Easy)
-- https://leetcode.com/problems/product-sales-analysis-i/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: JOIN, 날짜 함수

SELECT product_name, year, price
FROM Sales AS S
            INNER JOIN Product AS P ON S.product_id = P.product_id
