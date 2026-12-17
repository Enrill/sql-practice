-- HackerRank: Type of Triangle (Easy, Advanced Select)
-- https://www.hackerrank.com/challenges/what-type-of-triangle/problem
-- 언어: MySQL · 풀이일: 2026-04-02 · 사용 개념: CASE

SELECT CASE
            WHEN A + B <= C OR A + C <= B OR B + C <= A THEN 'Not A Triangle'
            WHEN A = B AND B = C THEN 'Equilateral'
            WHEN A = B OR B = C OR A = C THEN 'Isosceles'
            ELSE 'Scalene'
        END
FROM TRIANGLES
