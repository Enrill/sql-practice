-- LeetCode 550. Game Play Analysis IV (Medium)
-- https://leetcode.com/problems/game-play-analysis-iv/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: JOIN, 서브쿼리, CTE, GROUP BY·집계, 날짜 함수

# Write your MySQL query statement below

WITH first_login AS (
    SELECT player_id
         , MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id
)

SELECT ROUND(COUNT(DISTINCT a.player_id) / COUNT(DISTINCT f.player_id), 2) AS fraction
FROM first_login AS f
LEFT JOIN Activity AS a ON f.player_id = a.player_id
   AND a.event_date = DATE_ADD(f.first_date, INTERVAL 1 DAY);
