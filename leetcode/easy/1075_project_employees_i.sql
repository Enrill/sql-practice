-- LeetCode 1075. Project Employees I (Easy)
-- https://leetcode.com/problems/project-employees-i/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: JOIN, GROUP BY·집계

SELECT project_id, ROUND(AVG(experience_years), 2) AS average_years
FROM Project AS P
            INNER JOIN Employee AS E ON P.employee_id = E.employee_id
GROUP BY project_id
