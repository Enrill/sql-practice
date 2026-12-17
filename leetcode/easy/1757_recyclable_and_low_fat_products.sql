-- LeetCode 1757. Recyclable and Low Fat Products (Easy)
-- https://leetcode.com/problems/recyclable-and-low-fat-products/
-- 언어: MySQL · 풀이일: 2026-08-24 · 사용 개념: 기본 SELECT

# Write your MySQL query statement below

SELECT PRODUCT_ID
FROM PRODUCTS
WHERE LOW_FATS = 'Y' AND RECYCLABLE = 'Y'
