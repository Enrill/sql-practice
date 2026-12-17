-- LeetCode 1934. Confirmation Rate (Medium)
-- https://leetcode.com/problems/confirmation-rate/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: JOIN, GROUP BY·집계

# Write your MySQL query statement below

SELECT s.user_id,
       ROUND(AVG(IF(c.action = 'confirmed', 1, 0)), 2) AS confirmation_rate
FROM signups s
    LEFT JOIN confirmations c ON s.user_id = c.user_id
GROUP BY s.user_id
