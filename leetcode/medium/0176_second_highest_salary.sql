-- LeetCode 176. Second Highest Salary (Medium)
-- https://leetcode.com/problems/second-highest-salary/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 서브쿼리

# Write your MySQL query statement below

SELECT (
  SELECT DISTINCT salary
  FROM Employee
  ORDER BY salary DESC
  LIMIT 1 OFFSET 1
) AS SecondHighestSalary;

-- SELECT MAX(SALARY) AS SecondHighestSalary
-- FROM EMPLOYEE
-- WHERE SALARY <>(SELECT MAX(SALARY) FROM EMPLOYEE);
