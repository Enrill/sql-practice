-- LeetCode 584. Find Customer Referee (Easy)
-- https://leetcode.com/problems/find-customer-referee/
-- 언어: MySQL · 풀이일: 2026-08-25 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT name
FROM CUSTOMER
WHERE REFEREE_ID != 2 OR REFEREE_ID IS NULL
