USE ipl_analysis;

#Find total number of IPL matches
SELECT
    COUNT(*) AS total_matches
FROM matches;

#Find matches played in each season
SELECT
    season,
    COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;

#Find all matches played in Mumbai
SELECT *
FROM matches
WHERE city = 'Mumbai';

#Find all matches won by Mumbai Indians
SELECT
    id,
    season,
    team1,
    team2,
    winner
FROM matches
WHERE winner = 'Mumbai Indians';

#Find matches where the toss decision was to bat
SELECT
    id,
    season,
    toss_winner,
    toss_decision
FROM matches
WHERE toss_decision = 'bat';