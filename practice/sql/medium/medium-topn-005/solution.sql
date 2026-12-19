-- Xom Data · Top two films per genre, rank included
-- Problem: https://xomdata.com/practice/medium-topn-005
-- Solved: 2026-12-18

-- Write your SQL here
SELECT * FROM (
    SELECT genre, 
    ROW_NUMBER() OVER(PARTITION BY genre ORDER BY revenue DESC, title) AS rank_in_genre, 
    title, revenue
    FROM box_office
) t WHERE rank_in_genre <= 2
ORDER BY genre, rank_in_genre, title;
