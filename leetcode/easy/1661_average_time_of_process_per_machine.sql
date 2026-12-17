-- LeetCode 1661. Average Time of Process per Machine (Easy)
-- https://leetcode.com/problems/average-time-of-process-per-machine/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: GROUP BY·집계, CASE

# Write your MySQL query statement below

SELECT machine_id
	,  ROUND(SUM(CASE WHEN activity_type = 'end' THEN timestamp ELSE -timestamp END) / COUNT(DISTINCT process_id),3) processing_time 
FROM Activity 
GROUP BY machine_id
