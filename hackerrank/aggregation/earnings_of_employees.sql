-- HackerRank: Top Earners (Easy, Aggregation)
-- https://www.hackerrank.com/challenges/earnings-of-employees/problem
-- 언어: MySQL · 풀이일: 2026-04-17 · 사용 개념: 서브쿼리

SELECT 
    MAX(salary * months) AS max_earnings,
    COUNT(*)
FROM Employee
WHERE salary * months = (
    SELECT MAX(salary * months)
    FROM Employee
)
