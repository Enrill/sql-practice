-- HackerRank: African Cities (Easy, Basic Join)
-- https://www.hackerrank.com/challenges/african-cities/problem
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN

/*
 Given the CITY and COUNTRY tables, query the names of all cities where the CONTINENT is 'Africa'.
 Note: CITY.CountryCode and COUNTRY.Code are matching key columns.
*/

SELECT ct.NAME
FROM CITY AS ct
    INNER JOIN COUNTRY co ON ct.CountryCode = co.Code
WHERE co.CONTINENT = 'Africa'
