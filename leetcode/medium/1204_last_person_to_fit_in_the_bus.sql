-- LeetCode 1204. Last Person to Fit in the Bus (Medium)
-- https://leetcode.com/problems/last-person-to-fit-in-the-bus/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 서브쿼리, 윈도우 함수

SELECT person_name
FROM(
    SELECT person_name
         , SUM(weight) OVER (ORDER BY turn) AS Total_Weight
    FROM Queue
) AS w
WHERE Total_Weight <= 1000
ORDER BY Total_Weight DESC
LIMIT 1;
