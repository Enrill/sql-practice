-- LeetCode 1378. Replace Employee ID With The Unique Identifier (Easy)
-- https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: JOIN

# Write your MySQL query statement below

SELECT EU.unique_id, E.NAME
FROM Employees AS E
    LEFT JOIN EmployeeUNI AS EU ON E.ID = EU.ID
