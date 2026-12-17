-- HackerRank: Weather Observation Station 4 (Easy, Basic Select)
-- https://www.hackerrank.com/challenges/weather-observation-station-4/problem
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: 기본 SELECT

SELECT COUNT(CITY) - COUNT(DISTINCT CITY)
FROM STATION
