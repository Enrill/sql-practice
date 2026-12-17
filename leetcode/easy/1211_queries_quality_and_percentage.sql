-- LeetCode 1211. Queries Quality and Percentage (Easy)
-- https://leetcode.com/problems/queries-quality-and-percentage/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: GROUP BY·집계

# Write your MySQL query statement below

SELECT QUERY_NAME
     , ROUND(AVG(RATING / POSITION), 2) AS QUALITY
     , ROUND(AVG(RATING < 3) * 100, 2) AS POOR_QUERY_PERCENTAGE
FROM QUERIES
GROUP BY QUERY_NAME
