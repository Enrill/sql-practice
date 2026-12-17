-- HackerRank: Population Density Difference (Easy, Aggregation)
-- https://www.hackerrank.com/challenges/population-density-difference/problem
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: 기본 SELECT

SELECT MAX(POPULATION) - MIN(POPULATION)
FROM CITY
