#Find batsmen whose total runs are greater than the average runs scored per batsman
SELECT
    batter,
    SUM(batsman_runs) AS total_runs
FROM deliveries
GROUP BY batter
HAVING SUM(batsman_runs) >
(
    SELECT AVG(player_runs)
    FROM
    (
        SELECT SUM(batsman_runs) AS player_runs
        FROM deliveries
        GROUP BY batter
    ) AS player_totals
)
ORDER BY total_runs DESC;

#Classify matches based on their winning margins
SELECT
    id,
    season,
    winner,
    result,
    result_margin,
    CASE
        WHEN result = 'no result' THEN 'No Result'
        WHEN result = 'tie' THEN 'Tied Match'
        WHEN result = 'runs' AND result_margin >= 50 THEN 'Big Win by Runs'
        WHEN result = 'runs' THEN 'Close Win by Runs'
        WHEN result = 'wickets' AND result_margin >= 7 THEN 'Big Win by Wickets'
        WHEN result = 'wickets' THEN 'Close Win by Wickets'
        ELSE 'Other'
    END AS match_category
FROM matches;

#Find how often the toss winner also won the match
SELECT
    COUNT(*) AS total_matches,
    SUM(
        CASE
            WHEN toss_winner = winner THEN 1
            ELSE 0
        END
    ) AS toss_winner_match_wins,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN toss_winner = winner THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS toss_to_match_win_percentage
FROM matches
WHERE winner IS NOT NULL;