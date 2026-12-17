-- LeetCode 602. Friend Requests II: Who Has the Most Friends (Medium)
-- https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
-- 언어: MySQL · 풀이일: 2026-08-31 · 사용 개념: 서브쿼리, CTE, GROUP BY·집계, UNION

# Write your MySQL query statement below

WITH friend AS (
    SELECT accepter_id AS id
    FROM RequestAccepted 
    
    UNION ALL 
    
    SELECT requester_id AS id
    FROM RequestAccepted 
)

SELECT id
     , COUNT(id) AS num
FROM friend
GROUP BY id
ORDER BY num DESC
LIMIT 1
