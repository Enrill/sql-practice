-- LeetCode 596. Classes With at Least 5 Students (Easy)
-- https://leetcode.com/problems/classes-with-at-least-5-students/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: GROUP BY·집계, HAVING

SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5
