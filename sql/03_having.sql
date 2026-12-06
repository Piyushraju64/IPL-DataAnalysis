#Find teams that have won more than 50 matches
SELECT
    winner,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
HAVING COUNT(*) > 50
ORDER BY total_wins DESC;

#Find batsmen who have scored more than 3,000 runs
SELECT
    batter,
    SUM(batsman_runs) AS total_runs
FROM deliveries
GROUP BY batter
HAVING SUM(batsman_runs) > 3000
ORDER BY total_runs DESC;

#Find venues that have hosted more than 30 matches
SELECT
    venue,
    COUNT(*) AS total_matches
FROM matches
GROUP BY venue
HAVING COUNT(*) > 30
ORDER BY total_matches DESC;