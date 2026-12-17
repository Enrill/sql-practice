-- LeetCode 197. Rising Temperature (Easy)
-- https://leetcode.com/problems/rising-temperature/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: 날짜 함수

# Write your MySQL query statement below

SELECT w1.id
FROM Weather w1, Weather w2
WHERE DATEDIFF(w1.recordDate, w2.recordDate) = 1 AND w1.temperature > w2.temperature;
