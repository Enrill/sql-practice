-- HackerRank: Population Census  (Easy, Basic Join)
-- https://www.hackerrank.com/challenges/asian-population/problem
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN

SELECT SUM(ct.POPULATION)
FROM CITY AS ct
    INNER JOIN COUNTRY AS co ON ct.CountryCode = co.Code
WHERE co.CONTINENT = 'Asia'
