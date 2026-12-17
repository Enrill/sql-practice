-- LeetCode 178. Rank Scores (Medium)
-- https://leetcode.com/problems/rank-scores/
-- 언어: MySQL · 풀이일: 2026-04-23 · 사용 개념: 윈도우 함수

# Write your MySQL query statement below

SELECT score
     , DENSE_RANK() OVER (ORDER BY score DESC) AS 'rank'
FROM Scores
ORDER BY score DESC
