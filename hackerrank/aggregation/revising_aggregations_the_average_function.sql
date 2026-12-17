-- HackerRank: Revising Aggregations - Averages (Easy, Aggregation)
-- https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: 기본 SELECT

SELECT AVG(POPULATION)
FROM CITY
WHERE DISTRICT LIKE 'California'
