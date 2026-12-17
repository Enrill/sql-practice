-- LeetCode 1731. The Number of Employees Which Report to Each Employee (Easy)
-- https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: JOIN, GROUP BY·집계

# Write your MySQL query statement below

SELECT M.EMPLOYEE_ID
     , M.NAME
     , COUNT(E.EMPLOYEE_ID) AS REPORTS_COUNT
     , ROUND(AVG(E.AGE)) AS AVERAGE_AGE
FROM EMPLOYEES E
    JOIN EMPLOYEES M ON E.REPORTS_TO = M.EMPLOYEE_ID
GROUP BY M.EMPLOYEE_ID
ORDER BY M.EMPLOYEE_ID
