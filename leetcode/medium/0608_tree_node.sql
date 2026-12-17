-- LeetCode 608. Tree Node (Medium)
-- https://leetcode.com/problems/tree-node/
-- 언어: MySQL · 풀이일: 2026-04-17 · 사용 개념: 서브쿼리, CASE

SELECT id,
        CASE 
            WHEN p_id IS NULL THEN 'Root'
            WHEN id NOT IN (SELECT DISTINCT p_id FROM Tree WHERE p_id IS NOT NULL) THEN 'Leaf'
            ELSE 'Inner'
        END AS type
FROM Tree
