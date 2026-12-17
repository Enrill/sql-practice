-- LeetCode 1683. Invalid Tweets (Easy)
-- https://leetcode.com/problems/invalid-tweets/
-- 언어: MySQL · 풀이일: 2026-08-25 · 사용 개념: 문자열 함수

# Write your MySQL query statement below

SELECT TWEET_ID
FROM TWEETS
WHERE LENGTH(CONTENT) > 15
