-- HackerRank: Contest Leaderboard (Medium, Basic Join)
-- https://www.hackerrank.com/challenges/contest-leaderboard/problem
-- 언어: MySQL · 풀이일: 2026-04-17 · 사용 개념: JOIN, 서브쿼리, GROUP BY·집계, HAVING

/*
 Write a query to print the hacker_id, name, and total score of the hackers ordered by the descending score. 
 If more than one hacker achieved the same total score, then sort the result by ascending hacker_id. 
 Exclude all hackers with a total score of  from your result.
 */
 
SELECT h.hacker_id, h.name, SUM(ms.max_score) AS total_score
FROM Hackers h
JOIN (
    SELECT hacker_id, challenge_id, MAX(score) AS max_score
    FROM Submissions
    GROUP BY hacker_id, challenge_id
) ms
ON h.hacker_id = ms.hacker_id
GROUP BY h.hacker_id, h.name
HAVING SUM(ms.max_score) > 0
ORDER BY total_score DESC, h.hacker_id ASC;
