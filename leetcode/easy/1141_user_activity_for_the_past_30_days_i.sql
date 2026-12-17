-- LeetCode 1141. User Activity for the Past 30 Days I (Easy)
-- https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
-- 언어: MySQL · 풀이일: 2026-08-28 · 사용 개념: GROUP BY·집계, 날짜 함수

SELECT activity_date AS day
     , COUNT(DISTINCT user_id) active_users
FROM Activity
WHERE activity_date BETWEEN DATE_SUB('2019-07-27', INTERVAL 29 DAY) AND '2019-07-27'
GROUP BY activity_date
