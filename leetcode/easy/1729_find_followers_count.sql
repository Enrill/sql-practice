-- LeetCode 1729. Find Followers Count (Easy)
-- https://leetcode.com/problems/find-followers-count/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: GROUP BY·집계

# Write your MySQL query statement below

SELECT USER_ID, COUNT(*) AS FOLLOWERS_COUNT
FROM FOLLOWERS
GROUP BY USER_ID
ORDER BY USER_ID
