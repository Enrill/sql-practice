-- LeetCode 511. Game Play Analysis I (Easy)
-- https://leetcode.com/problems/game-play-analysis-i/
-- 언어: MySQL · 풀이일: 2026-04-23 · 사용 개념: 서브쿼리, CTE, 윈도우 함수

# Write your MySQL query statement below

WITH login_log AS(
    SELECT player_id
        , event_date
        , RANK() OVER (PARTITION BY player_id ORDER BY event_date) AS first_login
    FROM Activity
)

SELECT player_id
     , event_date AS first_login
FROM login_log
WHERE first_login = 1
