-- LeetCode 1517. Find Users With Valid E-Mails (Easy)
-- https://leetcode.com/problems/find-users-with-valid-e-mails/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT *
FROM Users
WHERE REGEXP_LIKE(mail, '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\\.com$', 'c');
