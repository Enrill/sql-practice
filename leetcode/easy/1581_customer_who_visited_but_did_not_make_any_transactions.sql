-- LeetCode 1581. Customer Who Visited but Did Not Make Any Transactions (Easy)
-- https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- 언어: MySQL · 풀이일: 2026-08-26 · 사용 개념: JOIN, GROUP BY·집계

# Write your MySQL query statement below

SELECT V.CUSTOMER_ID, COUNT(*) AS COUNT_NO_TRANS
FROM VISITS AS V
    LEFT JOIN Transactions AS T ON V.VISIT_ID = T.VISIT_ID
WHERE T.VISIT_ID IS NULL
GROUP BY V.CUSTOMER_ID
