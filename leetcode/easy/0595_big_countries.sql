-- LeetCode 595. Big Countries (Easy)
-- https://leetcode.com/problems/big-countries/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT NAME, POPULATION, AREA
FROM World
WHERE area >= 3000000 OR population >= 25000000
