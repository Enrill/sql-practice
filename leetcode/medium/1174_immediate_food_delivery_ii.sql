-- LeetCode 1174. Immediate Food Delivery II (Medium)
-- https://leetcode.com/problems/immediate-food-delivery-ii/
-- 언어: MySQL · 풀이일: 2026-08-27 · 사용 개념: 서브쿼리, GROUP BY·집계, CASE

# Write your MySQL query statement below

SELECT ROUND(AVG(PREFERRED = 'IMMEDIATE') * 100, 2) AS IMMEDIATE_PERCENTAGE
FROM (
    SELECT *,
           CASE
               WHEN ORDER_DATE = CUSTOMER_PREF_DELIVERY_DATE
               THEN 'IMMEDIATE'
               ELSE 'SCHEDULED'
           END AS PREFERRED
    FROM DELIVERY
    WHERE (CUSTOMER_ID, ORDER_DATE) IN (
        SELECT CUSTOMER_ID, MIN(ORDER_DATE)
        FROM DELIVERY
        GROUP BY CUSTOMER_ID
    )
) AS PREP;
