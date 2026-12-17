-- HackerRank: Average Population of Each Continent (Easy, Basic Join)
-- https://www.hackerrank.com/challenges/average-population-of-each-continent/problem
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN, GROUP BY·집계

SELECT co.Continent, FLOOR(AVG(ct.Population))
FROM COUNTRY AS co
    INNER JOIN CITY AS ct ON co.Code = ct.CountryCode
GROUP BY co.Continent
