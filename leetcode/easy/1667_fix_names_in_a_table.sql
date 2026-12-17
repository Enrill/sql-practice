-- LeetCode 1667. Fix Names in a Table (Easy)
-- https://leetcode.com/problems/fix-names-in-a-table/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 문자열 함수

# Write your MySQL query statement below

SELECT USER_ID
     , CONCAT(UPPER(SUBSTR(NAME, 1, 1)), LOWER(SUBSTR(NAME, 2))) AS NAME
FROM USERS
ORDER BY USER_ID
