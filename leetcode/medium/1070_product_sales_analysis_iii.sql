-- LeetCode 1070. Product Sales Analysis III (Medium)
-- https://leetcode.com/problems/product-sales-analysis-iii/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: 서브쿼리, 윈도우 함수, 날짜 함수

# Write your MySQL query statement below

SELECT product_id
     , year AS first_year
     , quantity
     , price
FROM(
    SELECT product_id
        , year
        , quantity
        , price
        , RANK() OVER (PARTITION BY product_id ORDER BY year) AS rk
    FROM Sales
) AS t
WHERE rk = 1
