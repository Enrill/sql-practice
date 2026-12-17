-- LeetCode 1484. Group Sold Products By The Date (Easy)
-- https://leetcode.com/problems/group-sold-products-by-the-date/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: GROUP BY·집계, 문자열 함수

# Write your MySQL query statement below

SELECT SELL_DATE, COUNT(DISTINCT PRODUCT) AS NUM_SOLD, GROUP_CONCAT(DISTINCT PRODUCT ORDER BY PRODUCT) AS PRODUCTS
FROM ACTIVITIES
GROUP BY SELL_DATE
ORDER BY SELL_DATE
