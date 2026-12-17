-- HackerRank: Symmetric Pairs (Medium, Advanced Join)
-- https://www.hackerrank.com/challenges/symmetric-pairs/problem
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN, GROUP BY·집계, HAVING, UNION

/*
Enter your query here.
*/

-- X = Y
SELECT X, Y
FROM Functions f1
WHERE X = Y
GROUP BY X, Y
HAVING COUNT(*) = 2

UNION

-- X != Y
SELECT f1.X, f1.Y
FROM Functions f1
    INNER JOIN Functions f2 ON f1.X = f2.Y AND f1.Y = f2.X
WHERE f1.X < f1.Y
ORDER BY X
