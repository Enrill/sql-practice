-- LeetCode 1050. Actors and Directors Who Cooperated At Least Three Times (Easy)
-- https://leetcode.com/problems/actors-and-directors-who-cooperated-at-least-three-times/
-- 언어: MySQL · 풀이일: 2026-03-30 · 사용 개념: GROUP BY·집계, HAVING

SELECT actor_id
     , director_id
FROM ActorDirector
GROUP BY actor_id, director_id
HAVING COUNT(*) >= 3
