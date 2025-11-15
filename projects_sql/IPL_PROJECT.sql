IPL_PROJECT

ipl_db=# CREATE TABLE matches (
    id INTEGER PRIMARY KEY,
    season INTEGER,
    city VARCHAR(100),
    date DATE,
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(10),
    result VARCHAR(20),
    dl_applied INTEGER,
    winner VARCHAR(100),
    win_by_runs INTEGER,
    win_by_wickets INTEGER,
    player_of_match VARCHAR(100),
    venue VARCHAR(200),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100),
    umpire3 VARCHAR(100)
);
CREATE TABLE
ipl_db=# CREATE TABLE deliveries (
    match_id INTEGER,
    inning INTEGER,
    batting_team VARCHAR(100),
    bowling_team VARCHAR(100),
    over INTEGER,
    ball INTEGER,
    batsman VARCHAR(100),
    non_striker VARCHAR(100),
    bowler VARCHAR(100),
    is_super_over INTEGER,
    wide_runs INTEGER,
    bye_runs INTEGER,
    legbye_runs INTEGER,
    noball_runs INTEGER,
    penalty_runs INTEGER,
    batsman_runs INTEGER,
    extra_runs INTEGER,
    total_runs INTEGER,
    player_dismissed VARCHAR(100),
    dismissal_kind VARCHAR(50),
    fielder VARCHAR(100),
    FOREIGN KEY (match_id) REFERENCES matches(id)
);
CREATE TABLE

ipl_db=# \copy matches(id, season, city, date, team1, team2, toss_winner, toss_decision, result, dl_applied, winner, win_by_runs, win_by_wickets, player_of_match, venue, umpire1, umpire2, umpire3) FROM '/home/sahil/Documents/matches.csv' DELIMITER ',' CSV HEADER;
COPY 636
ipl_db=# \copy deliveries(match_id, inning, batting_team, bowling_team, over, ball, batsman, non_striker, bowler, is_super_over, wide_runs, bye_runs, legbye_runs, noball_runs, penalty_runs, batsman_runs, extra_runs, total_runs, player_dismissed, dismissal_kind, fielder) FROM '/home/sahil/Documents/deliveries.csv' DELIMITER ',' CSV HEADER;
COPY 150460


1)ipl_db=# SELECT batting_team, SUM(total_runs) AS total_runs
FROM deliveries
GROUP BY batting_team
ORDER BY total_runs DESC;
        batting_team         | total_runs 
-----------------------------+------------
 Mumbai Indians              |      24521
 Royal Challengers Bangalore |      23436
 Kings XI Punjab             |      23068
 Kolkata Knight Riders       |      21965
 Delhi Daredevils            |      21953
 Chennai Super Kings         |      20899
 Rajasthan Royals            |      17703
 Sunrisers Hyderabad         |      11652
 Deccan Chargers             |      11463
 Pune Warriors               |       6358
 Gujarat Lions               |       4862
 Rising Pune Supergiant      |       2470
 Rising Pune Supergiants     |       2063
 Kochi Tuskers Kerala        |       1901
(14 rows)


2)ipl_db=# SELECT batsman, SUM(batsman_runs) AS total_runs
FROM deliveries
WHERE batting_team = 'Royal Challengers Bangalore'
GROUP BY batsman
ORDER BY total_runs DESC
LIMIT 1;
 batsman | total_runs 
---------+------------
 V Kohli |       4423
(1 row)


3)ipl_db=# CREATE TABLE umpires (
    umpire VARCHAR(100) PRIMARY KEY,
    country VARCHAR(100)
);
\copy umpires(umpire, country) FROM '/home/sahil/Desktop/IPL_PROJECT/data/umpire_countries.csv' DELIMITER ',' CSV HEADER;
SELECT * FROM umpires LIMIT 5;
CREATE TABLE
COPY 36
    umpire    |   country   
--------------+-------------
 Aleem Dar    | Pakistan
 Asad Rauf    | Pakistan
 BF Bowden    | New Zealand
 Billy Bowden | New Zealand
 SJA Taufel   | Australia
(5 rows)

ipl_db=# SELECT DISTINCT u.umpire
FROM (
    SELECT umpire1 AS umpire FROM matches WHERE umpire1 IS NOT NULL
    UNION
    SELECT umpire2 FROM matches WHERE umpire2 IS NOT NULL
    UNION
    SELECT umpire3 FROM matches WHERE umpire3 IS NOT NULL
) AS m
JOIN umpires u ON m.umpire = u.umpire
WHERE u.country != 'India'
ORDER BY u.umpire;
     umpire      
-----------------
 Aleem Dar
 AL Hill
 Asad Rauf
 BF Bowden
 BG Jerling
 BNJ Oxenford
 BR Doctrove
 CB Gaffaney
 GAV Baxter
 HDPK Dharmasena
 IL Howell
 JD Cloete
 M Erasmus
 MR Benson
 NJ Llong
 PR Reiffel
 RB Tiffin
 RE Koertzen
 RJ Tucker
 RK Illingworth
 SD Fry
 SJA Taufel
 SJ Davis
 TH Wijewardene
(24 rows)


4)ipl_db=# SELECT
    season,
    team,
    COUNT(*) AS matches_played
FROM (
    SELECT season, team1 AS team FROM matches
    UNION ALL
    SELECT season, team2 AS team FROM matches
) AS teams
GROUP BY season, team
ORDER BY season, team;


5)ipl_db=# SELECT
    season,
    team,
    COUNT(*) AS matches_played
FROM (
    SELECT season, team1 AS team FROM matches
    UNION ALL
    SELECT season, team2 AS team FROM matches
) AS teams
GROUP BY season, team
ORDER BY season, team;
ipl_db=# SELECT season, COUNT(*) AS matches_played
FROM matches
GROUP BY season
ORDER BY season;
 season | matches_played 
--------+----------------
   2008 |             58
   2009 |             57
   2010 |             60
   2011 |             73
   2012 |             74
   2013 |             76
   2014 |             60
   2015 |             59
   2016 |             60
   2017 |             59
(10 rows)


6)ipl_db=# SELECT season, winner, COUNT(*) AS matches_won
FROM matches
WHERE winner IS NOT NULL
GROUP BY season, winner
ORDER BY season, matches_won DESC;


7)ipl_db=# SELECT season, winner, COUNT(*) AS matches_won
FROM matches
WHERE winner IS NOT NULL
GROUP BY season, winner
ORDER BY season, matches_won DESC;
ipl_db=# SELECT d.bowling_team, SUM(d.extra_runs) AS extra_runs_conceded
FROM deliveries d
JOIN matches m ON d.match_id = m.id
WHERE m.season = 2016
GROUP BY d.bowling_team
ORDER BY extra_runs_conceded DESC;
        bowling_team         | extra_runs_conceded 
-----------------------------+---------------------
 Royal Challengers Bangalore |                 156
 Kolkata Knight Riders       |                 122
 Rising Pune Supergiants     |                 108
 Sunrisers Hyderabad         |                 107
 Delhi Daredevils            |                 106
 Mumbai Indians              |                 102
 Kings XI Punjab             |                 100
 Gujarat Lions               |                  98
(8 rows)


8)ipl_db=# SELECT 
    d.bowler,
    ROUND(SUM(d.total_runs)::NUMERIC / (COUNT(*) / 6.0), 2) AS economy_rate
FROM deliveries d
JOIN matches m ON d.match_id = m.id
WHERE m.season = 2015
    AND d.is_super_over = 0
GROUP BY d.bowler
HAVING COUNT(*) >= 60
ORDER BY economy_rate ASC
LIMIT 10;
     bowler     | economy_rate 
----------------+--------------
 R Ashwin       |         5.73
 Z Khan         |         6.15
 MC Henriques   |         6.27
 MA Starc       |         6.75
 Sandeep Sharma |         6.93
 GB Hogg        |         6.99
 A Nehra        |         7.06
 JP Duminy      |         7.18
 SL Malinga     |         7.19
 S Aravind      |         7.20
(10 rows)

