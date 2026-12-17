-- LeetCode 610. Triangle Judgement (Easy)
-- https://leetcode.com/problems/triangle-judgement/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT *
     , IF(X + Y > Z AND Y + Z > X AND Z + X > Y, 'Yes', 'No') AS TRIANGLE
FROM TRIANGLE
