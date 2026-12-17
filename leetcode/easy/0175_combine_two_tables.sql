-- LeetCode 175. Combine Two Tables (Easy)
-- https://leetcode.com/problems/combine-two-tables/
-- 언어: MySQL · 풀이일: 2026-04-03 · 사용 개념: JOIN

# Write your MySQL query statement below

SELECT P.firstName, P.lastName, A.city, A.state
FROM PERSON AS P
    LEFT JOIN ADDRESS AS A ON P.personId = A.personId
