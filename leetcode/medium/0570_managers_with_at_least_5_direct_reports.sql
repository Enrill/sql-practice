-- LeetCode 570. Managers with at Least 5 Direct Reports (Medium)
-- https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: JOIN, GROUP BY·집계, HAVING

# Write your MySQL query statement below
SELECT m.name
FROM employee AS e
    INNER JOIN employee AS m ON e.managerId=m.id
GROUP BY e.managerId 
HAVING count(e.id)>=5
