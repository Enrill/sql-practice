-- LeetCode 180. Consecutive Numbers (Medium)
-- https://leetcode.com/problems/consecutive-numbers/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 서브쿼리, 윈도우 함수

# Write your MySQL query statement below

SELECT DISTINCT num AS ConsecutiveNums
FROM(
    SELECT num
         , LEAD(num, 1) OVER (ORDER BY id) AS num_1after
         , LEAD(num, 2) OVER (ORDER BY id) AS num_2after
    FROM Logs
) AS t
WHERE num = num_1after AND num_1after = num_2after
