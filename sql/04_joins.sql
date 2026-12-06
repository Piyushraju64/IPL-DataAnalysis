#Display each match with its total runs scored
SELECT
    m.id,
    m.season,
    m.team1,
    m.team2,
    SUM(d.total_runs) AS total_runs
FROM matches m
INNER JOIN deliveries d
    ON m.id = d.match_id
GROUP BY
    m.id,
    m.season,
    m.team1,
    m.team2
ORDER BY total_runs DESC;

#Find the top 10 batsmen along with the number of matches they played in
SELECT
    d.batter,
    COUNT(DISTINCT d.match_id) AS matches_played,
    SUM(d.batsman_runs) AS total_runs
FROM deliveries d
INNER JOIN matches m
    ON d.match_id = m.id
GROUP BY d.batter
ORDER BY total_runs DESC
LIMIT 10;

#Compare toss wins and match wins for each team
SELECT
    t.team,
    t.toss_wins,
    COALESCE(w.match_wins, 0) AS match_wins
FROM
(
    SELECT
        toss_winner AS team,
        COUNT(*) AS toss_wins
    FROM matches
    WHERE toss_winner IS NOT NULL
    GROUP BY toss_winner
) t
LEFT JOIN
(
    SELECT
        winner AS team,
        COUNT(*) AS match_wins
    FROM matches
    WHERE winner IS NOT NULL
    GROUP BY winner
) w
ON t.team = w.team
ORDER BY match_wins DESC;

#Find players who received the most Player of the Match awards
SELECT
    player_of_match,
    COUNT(*) AS total_awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY total_awards DESC
LIMIT 10;

#Find the highest innings totals with the season and batting team
SELECT
    m.season,
    d.match_id,
    d.inning,
    d.batting_team,
    SUM(d.total_runs) AS innings_total
FROM matches m
INNER JOIN deliveries d
    ON m.id = d.match_id
GROUP BY
    m.season,
    d.match_id,
    d.inning,
    d.batting_team
ORDER BY innings_total DESC
LIMIT 10;