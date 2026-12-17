-- LeetCode 1251. Average Selling Price (Easy)
-- https://leetcode.com/problems/average-selling-price/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: JOIN, GROUP BY·집계

# Write your MySQL query statement below

SELECT P.PRODUCT_ID,
       IFNULL(ROUND(SUM(P.PRICE * U.UNITS) / SUM(U.UNITS), 2), 0) AS AVERAGE_PRICE
FROM PRICES AS P
    LEFT JOIN UNITSSOLD AS U ON P.PRODUCT_ID = U.PRODUCT_ID AND U.PURCHASE_DATE BETWEEN P.START_DATE AND P.END_DATE 
GROUP BY PRODUCT_ID
