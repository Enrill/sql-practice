-- LeetCode 1907. Count Salary Categories (Medium)
-- https://leetcode.com/problems/count-salary-categories/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: CASE, UNION

# Write your MySQL query statement below

SELECT
    'Low Salary' As category
    ,COUNT(CASE WHEN income<20000 THEN 1 END) AS accounts_count
FROM accounts

UNION ALL

SELECT
    'Average Salary' AS category
    ,COUNT(CASE WHEN income BETWEEN 20000 AND 50000 THEN 1 END) AS accounts_count
FROM accounts

UNION ALL

SELECT 
    'High Salary' AS category
    ,COUNT(CASE WHEN income>50000 THEN 1 END) AS accounts_count
FROM accounts
