-- HackerRank: Revising Aggregations - The Sum Function (Easy, Aggregation)
-- https://www.hackerrank.com/challenges/revising-aggregations-sum/problem
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: 기본 SELECT

SELECT SUM(POPULATION)
FROM CITY
WHERE DISTRICT LIKE 'California'
