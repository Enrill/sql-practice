-- LeetCode 1193. Monthly Transactions I (Medium)
-- https://leetcode.com/problems/monthly-transactions-i/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: GROUP BY·집계, CASE, 날짜 함수

# Write your MySQL query statement below

SELECT DATE_FORMAT(trans_date, '%Y-%m') AS month
    , country
    , COUNT(id) AS trans_count
    , SUM(CASE WHEN state='approved' THEN 1 ELSE 0 END) AS approved_count
    , SUM(amount) AS trans_total_amount
    , SUM(CASE WHEN state='approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM transactions
GROUP BY month, country
