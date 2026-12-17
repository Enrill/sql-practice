-- LeetCode 619. Biggest Single Number (Easy)
-- https://leetcode.com/problems/biggest-single-number/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: 서브쿼리, GROUP BY·집계, HAVING

# Write your MySQL query statement below

SELECT MAX(NUM) AS NUM
FROM MYNUMBERS
WHERE NUM IN (SELECT NUM
              FROM MYNUMBERS
              GROUP BY NUM
              HAVING COUNT(*) = 1)
