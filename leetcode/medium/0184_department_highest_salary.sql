-- LeetCode 184. Department Highest Salary (Medium)
-- https://leetcode.com/problems/department-highest-salary/
-- 언어: MySQL · 풀이일: 2026-04-23 · 사용 개념: JOIN, 서브쿼리, 윈도우 함수, GROUP BY·집계

-- 서브쿼리 풀이
-- SELECT d.name AS Department, e.name AS Employee, e.salary AS Salary
-- FROM Employee e
-- INNER JOIN Department d ON e.departmentId = d.id
-- WHERE (e.departmentId, e.salary) IN (
--     SELECT departmentId, MAX(salary)
--     FROM Employee
--     GROUP BY departmentId
-- )

-- 순위함수 풀이
SELECT d.name AS Department
     , t.name AS Employee
     , t.salary AS Salary
FROM(
    SELECT departmentId
         , name
         , salary
         , RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rk
    FROM Employee
) AS t
    INNER JOIN Department AS d ON t.departmentId = d.id
WHERE rk = 1
