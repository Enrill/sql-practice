-- LeetCode 196. Delete Duplicate Emails (Easy)
-- https://leetcode.com/problems/delete-duplicate-emails/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: JOIN

# Write your MySQL query statement below

DELETE p1 
FROM Person p1
    JOIN Person p2 ON p1.email = p2.email AND p1.id > p2.id;
