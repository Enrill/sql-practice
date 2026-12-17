-- LeetCode 577. Employee Bonus (Easy)
-- https://leetcode.com/problems/employee-bonus/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: JOIN

# Write your MySQL query statement below

SELECT E.name, B.bonus
FROM EMPLOYEE AS E
    LEFT JOIN BONUS AS B ON E.empId = B.empId
WHERE B.bonus < 1000 OR B.bonus IS NULL
