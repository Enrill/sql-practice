-- LeetCode 185. Department Top Three Salaries (Hard)
-- https://leetcode.com/problems/department-top-three-salaries/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: JOIN, 서브쿼리, CTE, 윈도우 함수

# Write your MySQL query statement below

WITH salary_rank_by_department AS(
    SELECT d.name AS Department
        , e.name AS Employee
        , salary AS Salary
        , DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rk
    FROM Employee AS e
        INNER JOIN Department AS d ON e.departmentId = d.id
)

SELECT Department
     , Employee
     , Salary
FROM salary_rank_by_department
WHERE rk <= 3
