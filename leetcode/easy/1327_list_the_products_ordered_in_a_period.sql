-- LeetCode 1327. List the Products Ordered in a Period (Easy)
-- https://leetcode.com/problems/list-the-products-ordered-in-a-period/
-- 언어: MySQL · 풀이일: 2026-09-01 · 사용 개념: JOIN, GROUP BY·집계, HAVING, 날짜 함수

# Write your MySQL query statement below

SELECT P.PRODUCT_NAME AS PRODUCT_NAME, SUM(O.UNIT) AS UNIT
FROM PRODUCTS P
    JOIN ORDERS O USING (product_id)
WHERE YEAR(O.ORDER_DATE)='2020' AND MONTH(O.ORDER_DATE)='02'
GROUP BY P.PRODUCT_ID
HAVING SUM(O.UNIT)>=100
