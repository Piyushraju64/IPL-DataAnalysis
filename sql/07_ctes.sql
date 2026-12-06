#Find the highest run-scoring batsman in each season
WITH season_runs AS
(
    SELECT
        m.season,
        d.batter,
        SUM(d.batsman_runs) AS total_runs
    FROM matches m
    INNER JOIN deliveries d
        ON m.id = d.match_id
    GROUP BY m.season, d.batter
),
ranked_players AS
(
    SELECT
        season,
        batter,
        total_runs,
        ROW_NUMBER() OVER (
            PARTITION BY season
            ORDER BY total_runs DESC
        ) AS rn
    FROM season_runs
)
SELECT
    season,
    batter,
    total_runs
FROM ranked_players
WHERE rn = 1
ORDER BY season;

#Find the highest team innings score in each season
WITH innings_totals AS
(
    SELECT
        m.season,
        d.match_id,
        d.inning,
        d.batting_team,
        SUM(d.total_runs) AS total_runs
    FROM matches m
    INNER JOIN deliveries d
        ON m.id = d.match_id
    GROUP BY
        m.season,
        d.match_id,
        d.inning,
        d.batting_team
),
ranked_innings AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY season
            ORDER BY total_runs DESC
        ) AS innings_rank
    FROM innings_totals
)
SELECT *
FROM ranked_innings
WHERE innings_rank = 1
ORDER BY season;

#Find the top 10 wicket-taking bowlers
SELECT
    bowler,
    COUNT(*) AS wickets
FROM deliveries
WHERE is_wicket = 1
  AND dismissal_kind NOT IN (
      'run out',
      'retired hurt',
      'obstructing the field',
      'retired out'
  )
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;

#Analyse each team's batting performance and match wins
WITH batting_stats AS
(
    SELECT
        batting_team AS team,
        SUM(total_runs) AS total_runs,
        COUNT(DISTINCT match_id) AS matches_batted
    FROM deliveries
    GROUP BY batting_team
),
winning_stats AS
(
    SELECT
        winner AS team,
        COUNT(*) AS total_wins
    FROM matches
    WHERE winner IS NOT NULL
    GROUP BY winner
)
SELECT
    b.team,
    b.total_runs,
    b.matches_batted,
    COALESCE(w.total_wins, 0) AS total_wins,
    ROUND(
        b.total_runs / b.matches_batted,
        2
    ) AS average_runs_per_match
FROM batting_stats b
LEFT JOIN winning_stats w
    ON b.team = w.team
ORDER BY total_wins DESC;