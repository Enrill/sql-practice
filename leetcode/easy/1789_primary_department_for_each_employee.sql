-- LeetCode 1789. Primary Department for Each Employee (Easy)
-- https://leetcode.com/problems/primary-department-for-each-employee/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 서브쿼리, GROUP BY·집계, HAVING

# Write your MySQL query statement below

SELECT employee_id, department_id
FROM Employee
WHERE primary_flag='Y' OR 
    employee_id in
    (SELECT employee_id
    FROM Employee
    Group by employee_id
    having count(employee_id)=1)
