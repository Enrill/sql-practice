-- LeetCode 181. Employees Earning More Than Their Managers (Easy)
-- https://leetcode.com/problems/employees-earning-more-than-their-managers/
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN

# Write your MySQL query statement below

SELECT e.name AS Employee
FROM Employee AS e 
    INNER JOIN Employee AS m ON e.managerId = m.id
WHERE e.salary > m.salary
