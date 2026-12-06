#Rank the top 10 batsmen based on total runs
WITH player_runs AS
(
    SELECT
        batter,
        SUM(batsman_runs) AS total_runs
    FROM deliveries
    GROUP BY batter
)
SELECT
    batter,
    total_runs,
    RANK() OVER (ORDER BY total_runs DESC) AS player_rank
FROM player_runs
ORDER BY player_rank
LIMIT 10;

#Find the top three run scorers in each IPL season
WITH season_runs AS
(
    SELECT
        m.season,
        d.batter,
        SUM(d.batsman_runs) AS total_runs
    FROM deliveries d
    INNER JOIN matches m
        ON d.match_id = m.id
    GROUP BY m.season, d.batter
),
ranked_players AS
(
    SELECT
        season,
        batter,
        total_runs,
        DENSE_RANK() OVER (
            PARTITION BY season
            ORDER BY total_runs DESC
        ) AS player_rank
    FROM season_runs
)
SELECT *
FROM ranked_players
WHERE player_rank <= 3
ORDER BY season, player_rank;

#Rank teams based on total match wins
WITH team_wins AS
(
    SELECT
        winner AS team,
        COUNT(*) AS total_wins
    FROM matches
    WHERE winner IS NOT NULL
    GROUP BY winner
)
SELECT
    team,
    total_wins,
    DENSE_RANK() OVER (
        ORDER BY total_wins DESC
    ) AS team_rank
FROM team_wins
ORDER BY team_rank;

#Calculate the running total of runs scored by each batsman across the matches
WITH match_runs AS
(
    SELECT
        match_id,
        batter,
        SUM(batsman_runs) AS runs_scored
    FROM deliveries
    GROUP BY match_id, batter
)
SELECT
    match_id,
    batter,
    runs_scored,
    SUM(runs_scored) OVER (
        PARTITION BY batter
        ORDER BY match_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM match_runs
ORDER BY batter, match_id;

#Compare each batsman's total runs with the average batsman total
WITH player_runs AS
(
    SELECT
        batter,
        SUM(batsman_runs) AS total_runs
    FROM deliveries
    GROUP BY batter
)
SELECT
    batter,
    total_runs,
    ROUND(AVG(total_runs) OVER (), 2) AS average_runs,
    total_runs - AVG(total_runs) OVER () AS difference_from_average
FROM player_runs
ORDER BY total_runs DESC;