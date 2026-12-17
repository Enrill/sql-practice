-- LeetCode 1527. Patients With a Condition (Easy)
-- https://leetcode.com/problems/patients-with-a-condition/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT *
FROM PATIENTS
WHERE CONDITIONS LIKE "DIAB1%" OR CONDITIONS LIKE '% DIAB1%' ;
