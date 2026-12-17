-- LeetCode 1321. Restaurant Growth (Medium)
-- https://leetcode.com/problems/restaurant-growth/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 서브쿼리, CTE, 윈도우 함수, GROUP BY·집계

# Write your MySQL query statement below

WITH daily_sales AS(
    SELECT visited_on
        , SUM(amount) AS sales
    FROM Customer
    GROUP BY visited_on
)

SELECT visited_on
     , amount
     , average_amount
FROM (
    SELECT *
        , COUNT(*) OVER (ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS count_rows
        , SUM(sales) OVER (ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS amount
        , ROUND(AVG(sales) OVER (ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS average_amount
    FROM daily_sales
) AS t
WHERE count_rows = 7
ORDER BY visited_on
