-- Xom Data · Valedictorian, salutatorian, and the score gap
-- Problem: https://xomdata.com/practice/medium-topn-006
-- Solved: 2026-12-18

WITH ranked AS (
    SELECT
        class_name,
        ROW_NUMBER() OVER (
            PARTITION BY class_name
            ORDER BY score DESC, student_name ASC
        ) AS position,
        student_name,
        score,
        MAX(score) OVER (PARTITION BY class_name) AS top_score
    FROM students
)
SELECT
    class_name,
    position,
    student_name,
    score,
    top_score - score AS behind_top
FROM ranked
WHERE position <= 2
ORDER BY class_name ASC, position ASC;
