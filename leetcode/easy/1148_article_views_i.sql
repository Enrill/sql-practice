-- LeetCode 1148. Article Views I (Easy)
-- https://leetcode.com/problems/article-views-i/
-- 언어: MySQL · 풀이일: 2026-08-25 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT DISTINCT AUTHOR_ID AS id
FROM VIEWS
WHERE author_id = viewer_id
ORDER BY ID;
