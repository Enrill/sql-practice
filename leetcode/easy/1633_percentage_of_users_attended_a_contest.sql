-- LeetCode 1633. Percentage of Users Attended a Contest (Easy)
-- https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: JOIN, 서브쿼리, GROUP BY·집계

# Write your MySQL query statement below

SELECT R.CONTEST_ID
     , ROUND(COUNT(DISTINCT U.USER_ID)*100 / (SELECT COUNT(*) FROM USERS), 2) AS percentage
FROM USERS AS U
    JOIN REGISTER AS R ON U.USER_ID = R.USER_ID
GROUP BY R.CONTEST_ID
ORDER BY PERCENTAGE DESC, R.CONTEST_ID
