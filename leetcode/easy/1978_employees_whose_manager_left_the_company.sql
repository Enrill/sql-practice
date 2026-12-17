-- LeetCode 1978. Employees Whose Manager Left the Company (Easy)
-- https://leetcode.com/problems/employees-whose-manager-left-the-company/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: JOIN

# Write your MySQL query statement below

SELECT E.EMPLOYEE_ID
FROM EMPLOYEES AS E 
    LEFT JOIN EMPLOYEES AS M ON E.MANAGER_ID = M.EMPLOYEE_ID
WHERE E.SALARY < 30000 AND E.MANAGER_ID IS NOT NULL AND M.EMPLOYEE_ID IS NULL
ORDER BY E.EMPLOYEE_ID
