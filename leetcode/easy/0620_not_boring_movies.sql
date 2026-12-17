-- LeetCode 620. Not Boring Movies (Easy)
-- https://leetcode.com/problems/not-boring-movies/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT *
FROM CINEMA
WHERE ID % 2 = 1 AND DESCRIPTION != 'BORING'
ORDER BY RATING DESC;
