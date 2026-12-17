-- LeetCode 2356. Number of Unique Subjects Taught by Each Teacher (Easy)
-- https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: GROUP BY·집계

# Write your MySQL query statement below

SELECT TEACHER_ID, COUNT(DISTINCT SUBJECT_ID) AS CNT
FROM TEACHER
GROUP BY TEACHER_ID
